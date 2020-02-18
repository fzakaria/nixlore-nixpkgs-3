From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: add rustc.llvm to buildInputs
Date: Tue, 18 Feb 2020 11:09:45 +0000
Message-ID: <80401.rc380606156@nixpkgs.nixlore.dev>
In-Reply-To: <80401.patch.502c0ee8994b@nixpkgs.nixlore.dev>
References: <80401@nixpkgs.nixlore.dev> <80401.patch.502c0ee8994b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80401#discussion_r380606156
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
> @@ -11,7 +11,7 @@ rustPlatform.buildRustPackage {
>    # changes hash of vendor directory otherwise
>    dontUpdateAutotoolsGnuConfigScripts = true;
>  
> -  buildInputs = [ rustc ] ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];
> +  buildInputs = [ rustc llvm_9 ] ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];

Please add `passthru.llvm = llvmShared;` in `pkgs/development/compilers/rust/rustc.nix` and than replace llvm_9 with `rustc.llvm`. That way we always keep llvm of clippy in sync with what rustc uses.
