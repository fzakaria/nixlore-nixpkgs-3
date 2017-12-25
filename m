From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update vdirsyncer
Date: Mon, 25 Dec 2017 14:50:36 +0000
Message-ID: <33052.rc158646808@nixpkgs.nixlore.dev>
In-Reply-To: <33052.rc158646109@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev> <33052.rc158646109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052#discussion_r158646808
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, python3Packages, buildPythonPackage, fetchurl }:
> +
> +buildPythonPackage rec {
> +  pname = "milksnake";
> +  version = "0.1.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {

because you request a zip. It needs `extension = "zip";'
