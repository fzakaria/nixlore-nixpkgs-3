From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:23:37 +0000
Message-ID: <66534.rc313111588@nixpkgs.nixlore.dev>
In-Reply-To: <66534.patch.13821cb1c717@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.patch.13821cb1c717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313111588
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, python3Packages }:
> +
> +with python3Packages; buildPythonPackage rec {
> +  pname = "rivalcfg";
> +  version = "3.6.0";
> +
> +  meta = with stdenv.lib; {

meta usually goes at the bottom, though this is just a style thing
