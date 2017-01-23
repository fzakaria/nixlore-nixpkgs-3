From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Mon, 23 Jan 2017 15:50:42 +0000
Message-ID: <21999.rc97346932@nixpkgs.nixlore.dev>
In-Reply-To: <21999.rc97296240@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.rc97296240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97346932
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dnschain/default.nix b/pkgs/servers/dnschain/default.nix
> @@ -1,11 +1,51 @@
> [...]
> -# then add "coffee-script" manually as a dependecy for "dnschain"
> -# in package.nix.
> +{ stdenv, fetchFromGitHub, callPackage, makeWrapper, openssl }:
>  
>  let
> -  np = nodePackages.override { generated = ./package.nix; self = np; };
> -in
> +  nodePackages = callPackage (import ../../top-level/node-packages.nix) {

See #22041
