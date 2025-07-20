From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Sun, 20 Jul 2025 23:11:03 +0000
Message-ID: <74148.c3094850724@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3094850724
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MordragT thanks for all the info!
You don't have to make a second repo, but just to verify if I saw everything:
```
pkgs/
  build-support/
    fetch-intel-deb
  by-name/
    intel-*
    oneapi-*
    llama-cpp-sycl
    ollama-sycl
    openvino-tokenizers
  by-scope/
    intel-*
    pti-gpu
```

That should be all the Intel stuff in your repo, right?
I'm gonna give compiling `intel/llvm` a shot. I noticed you're using llvmPackages_20, but afaict they're on 21 already so that may be 

You mentioned violating Intel's license - is patching against their license on toolkits and .debs? I couldn't find their licensing on the closed-source / binary blob stuff
If the package is marked as unfree, users have to build locally, so that may provide sort of a loophole? Nix servers won't actually end up directly distributing it. You could maybe argue it facilitates it or something though, but IANAL.

@izelnakri yeah I just mean `icx`/`icpx` for now. If you have some projects you're trying to compile, I'd appreciate if you could test them with `icx`/`icpx` from my PR.

For quick reference, here's the flags you currently (manually) need to pass.

```
CLANG_PATH=$(nix build nixpkgs#clang --print-out-paths)
ONEAPI_PATH=$(NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#intel-oneapi-basekit --print-out-paths)

cat "$CLANG_PATH"/nix-support/*flags | sed "s#${CLANG_PATH}/resource-root#${ONEAPI_PATH}/opt/intel/oneapi/compiler/latest/lib/clang/21#g
```


For the toolkits, there's several paths I see for packaging, especially wrt. wrapping (as `wrapCC` expects everything in `$out/bin` but right now it's in `$out/.../compiler/latest/bin`)

- keep it as one derivation with all the components; most likely best for compatibility, but how would patching work
- keep the derivation as is but make a second wrapped one using `symlinkJoin` or similar to replace just the compilers with wrapped ones 
- try to split up the components into several derivations (`intel-oneapi-basekit.{compilers,mpi,...}`); would probably work most nicely with `wrapCC` and `stdenv` stuff but would complicate the derivation a bunch

thoughts?
