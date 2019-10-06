From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Sun, 06 Oct 2019 01:46:03 +0000
Message-ID: <70238.c538704179@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-538704179
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that the correct way is using something like `pkgs.pkgsCross.wasi32.rustc`, however you must use `pkgs.pkgsCross.wasi32.buildPackages.rustc` because wasm isn't supported in nixpkgs for rustc right now (at least I think that's why). However, that doesn't work because it's wasm32-unknown-wasi rather than wasm32-unknown-unknown (I think, it just fails on an `unwrap()`), and there's other fixes needed anyway. I have an overlay to add targets that I made before pkgsCross and just updated as I needed wasm again. I'm not sure how to convert it to the proper cross-compilation methods as wasm seems to want `rust-lld` which is included when using the included llvm, rather than the system one which is not ideal.

I also use this for building nightly, so I removed some parts. Not sure what openssl was needed for, but might as well leave it. The postUnpack may just be fixing nightly things and might even need to be removed. Emscripten can be removed, unless you want it. You may be able to build with the profiler, but I had some sort of problem at least on nightly. A lot of the preFixup is obviously unnecessary, but I smuggled out an unadulterated rust-lld when figuring out how to use it. You'll also need around 14 GiB of ram free and 12 GiB or so allocated to /tmp. 
```
  rustcStable = super.rust.packages.stable.rustc;
  rustc = (rustcStable.overrideAttrs (oldAttrs: rec {
    buildInputs = oldAttrs.buildInputs ++ [ self.pkg-config self.openssl ];
    postUnpack = ''
    ls -R $sourceRoot/src/llvm-project/compiler-rt/
    rm -r $sourceRoot/src/llvm-project/compiler-rt/
    '';
    configureFlags = let add_flags = [
      "--enable-full-tools" # something about llvm, not related to --tools
      "--enable-emscripten"
      "--release-channel=nightly"
      "--target=x86_64-unknown-linux-gnu,wasm32-unknown-unknown,asmjs-unknown-emscripten"
      "--tools=" # don't build cargo, clippy, etc. as they break stuff
    ];
    in (builtins.filter (x: !builtins.any (y: x == y) ([
      "--enable-profiler" ["--enable-profiler"]
      "--release-channel=stable"
      "--target=x86_64-unknown-linux-gnu"
                         ] ++ add_flags)) ({ configureFlags = []; } // oldAttrs).configureFlags)
    ++ add_flags;

    preFixup = ''
    # mv $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld $out/bin/
    mkdir -p $out/etc/ || true
    tar -cf $out/etc/rust-lld.tar.xz $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    pwd
    tar -cf ./rust-lld.tar.xz $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true

    ldd $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    patchelf --print-interpreter $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true


    patchelf --print-rpath $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    patchelf --shrink-rpath $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    patchelf --print-rpath $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    patchelf --set-rpath \$ORIGIN/../lib:$out/lib:${self.stdenv.cc.libc}/lib:${self.stdenv.cc.cc.lib}/lib $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    patchelf --print-rpath $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld || true
    ln -s ../lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld $out/bin/rust-lld || true
    ln -s $out/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld $out/bin/rust-lld2 || true
    '';
  })).override {
    withBundledLLVM = true; # using wasm target uses rust-lld
  };

```

I would be interested in upstreaming these changes, if they've been done appropriately. Someone would need to give me a hint on rust-lld, unless it's fine to just compile the bundled llvm when wanting wasm support. There'd also need to be a wasm32-unknown-unknown system?
