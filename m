From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coordinates: init at 0.4.0
Date: Wed, 08 Jan 2020 20:10:36 +0000
Message-ID: <77335.rc364421453@nixpkgs.nixlore.dev>
In-Reply-To: <77335.patch.71fa74ed98d1@nixpkgs.nixlore.dev>
References: <77335@nixpkgs.nixlore.dev> <77335.patch.71fa74ed98d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77335#discussion_r364421453
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coordinates/default.nix b/pkgs/development/python-modules/coordinates/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "coordinates";
> +  version = "0.4.0";
> +

Please set `disabled = !isPy3k;`.
