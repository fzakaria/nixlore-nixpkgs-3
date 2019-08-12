From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:46:53 +0000
Message-ID: <66534.rc313120814@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313112216@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313112216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313120814
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, python3Packages }:
> +
> +with python3Packages; buildPythonPackage rec {

I am not sure, I am not a python expert. My query was more about using with instead of `python3Packages.buildPythonPackage` here and moving the `with python3Packages` to the buildInputs. It can be confusing to have big with clauses, for example it is not obvious that the build inputs are coming form `python3Packages`
