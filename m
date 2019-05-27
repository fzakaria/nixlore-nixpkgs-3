From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: refactor src from requireFile to fetchurl
Date: Mon, 27 May 2019 07:34:41 +0000
Message-ID: <62109.rc287677033@nixpkgs.nixlore.dev>
In-Reply-To: <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
References: <62109@nixpkgs.nixlore.dev> <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62109#discussion_r287677033
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
> @@ -10,10 +10,11 @@ let
>    libPath = "${stdenv.lib.makeLibraryPath packages}";
>  in
>  stdenv.mkDerivation rec {
> -  name = "genymotion-${version}";
> +  pname = "genymotion";
>    version = "2.8.0";
> +  name = "${pname}-${version}";

youi dont need to specify `name`, it will be generated from pname and version.
