From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: init at 190405.003.2019.04.01.19
Date: Sun, 14 Apr 2019 20:40:30 +0000
Message-ID: <59140.rc275173309@nixpkgs.nixlore.dev>
In-Reply-To: <59140.patch.16987b936fb4@nixpkgs.nixlore.dev>
References: <59140@nixpkgs.nixlore.dev> <59140.patch.16987b936fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59140#discussion_r275173309
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "graphene-hardened-malloc-${version}";
> +  version = "PQ2A.190405.003.2019.04.01.19";

This version string will fail to parse, as in

> nix-repl> builtins.parseDrvName "graphene-hardened-malloc-PQ2A.190405.003.2019.04.01.19"
{ name = "graphene-hardened-malloc-PQ2A.190405.003.2019.04.01.19"; version = ""; }
