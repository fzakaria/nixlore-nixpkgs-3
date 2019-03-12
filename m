From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Tue, 12 Mar 2019 17:08:44 +0000
Message-ID: <56540.rc264787001@nixpkgs.nixlore.dev>
In-Reply-To: <56540.patch.a891ae51303f@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev> <56540.patch.a891ae51303f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#discussion_r264787001
X-GitHub-Login: Mic92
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

Is this something we should set by default in `buildRustPackage`?
