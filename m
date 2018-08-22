From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrolabe-generator: init at 3.3
Date: Wed, 22 Aug 2018 18:14:53 +0000
Message-ID: <45429.rc212055391@nixpkgs.nixlore.dev>
In-Reply-To: <45429.patch.1fdbe60d3c98@nixpkgs.nixlore.dev>
References: <45429@nixpkgs.nixlore.dev> <45429.patch.1fdbe60d3c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45429#discussion_r212055391
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/astrolabe-generator/default.nix b/pkgs/applications/science/astronomy/astrolabe-generator/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, jre, makeWrapper, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "astrolabe-generator-${version}";
> +  version = "3.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/wymarc/astrolabe-generator/releases/download/v3.3/AstrolabeGenerator-3.3.zip";

if you use `${version}` instead of `3.3` here it will be easier to upgrade in the future.
