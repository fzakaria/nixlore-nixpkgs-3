From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: add rustc.llvm to buildInputs
Date: Tue, 18 Feb 2020 16:47:36 +0000
Message-ID: <80401.rc380798889@nixpkgs.nixlore.dev>
In-Reply-To: <80401.rc380606156@nixpkgs.nixlore.dev>
References: <80401@nixpkgs.nixlore.dev> <80401.rc380606156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80401#discussion_r380798889
X-GitHub-Login: cole-h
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

What a neat trick! I've done so.
