From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.simplekml: Init at 1.3.1
Date: Wed, 21 Nov 2018 15:22:03 +0000
Message-ID: <50883.rc235429512@nixpkgs.nixlore.dev>
In-Reply-To: <50883.patch.45d9336d5c15@nixpkgs.nixlore.dev>
References: <50883@nixpkgs.nixlore.dev> <50883.patch.45d9336d5c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50883#discussion_r235429512
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplekml/default.nix b/pkgs/development/python-modules/simplekml/default.nix
> @@ -0,0 +1,19 @@
> +{ lib , buildPythonPackage , fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "simplekml";
> +  version = "1.3.1";
> +  name = "simplekml-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
