From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpdf: init at 1.7.2
Date: Thu, 08 Feb 2018 12:24:02 +0000
Message-ID: <34733.rc166917835@nixpkgs.nixlore.dev>
In-Reply-To: <34733.patch.266292a4bc85@nixpkgs.nixlore.dev>
References: <34733@nixpkgs.nixlore.dev> <34733.patch.266292a4bc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34733#discussion_r166917835
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf/default.nix b/pkgs/development/python-modules/fpdf/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, lib, writeText, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "fpdf";
> +  version = "1.7.2";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
