From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 18:37:44 +0000
Message-ID: <19973.rc85665992@nixpkgs.nixlore.dev>
In-Reply-To: <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85665992
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
> @@ -2,24 +2,27 @@
> [...]
>  }@args:
>  
>  let
> -  inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
> +  nodejs = import ./nodejs.nix args;
> +  baseName = if disableNpm then "nodejs-slim" else "nodejs";
> +in
> +  stdenv.mkDerivation ( nodejs // rec {

nit: remove the space before `nodejs`
