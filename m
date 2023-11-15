From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Wed, 15 Nov 2023 10:25:50 +0000
Message-ID: <70238.c1812188259@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-1812188259
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitely got easier packaging rust software with wasm components but still quite some pain. 

1. It is enough to include `cargo` and `rustc-wasm32` in your `buildInputs` for getting both targets compiled in one cargo environment.
2. I also got the missing `rust-lld` that is missing in nixpkgs. Since this problem arose from the dependencies I used following workaround:

```
 rust-lld = symlinkJoin {
    name = "rust-lld";
    paths = [ rustc-wasm32.llvmPackages.lld ];
    postBuild = ''
      ln -s $out/bin/lld $out/bin/rust-lld
    '';
  };
```

Include this in `nativeBuildInputs` and it worked for spyglass. I'm very confused about `rust-lld`. It is part of bootstrap rust package, but it is also *not* in the rustup toolchain. Some distros seem to ship to.
Maybe we should add in the rustc installPhase:
```
ln -s ${llvmPackages.lld}/bin/lld $out/bin/rust-lld
```
???
