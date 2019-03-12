From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Tue, 12 Mar 2019 17:10:40 +0000
Message-ID: <56540.rc264787886@nixpkgs.nixlore.dev>
In-Reply-To: <56540.rc264787001@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.rc264787001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r264787886
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/synapse-bt/default.nix b/pkgs/applications/networking/p2p/synapse-bt/default.nix
> @@ -13,10 +13,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  buildInputs = [ pkgconfig openssl ] ++ stdenv.lib.optional stdenv.isDarwin Security;
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ openssl ] ++ stdenv.lib.optional stdenv.isDarwin Security;
>  
>    cargoBuildFlags = [ "--all" ];
>  
> +  PKG_CONFIG_ALLOW_CROSS = 1;

possibly, it's for `pkg-config` so ostensibly it would need to be set anywhere `pkg-config` is used during cross-compilation. Don't know how to handle all those cases though.
