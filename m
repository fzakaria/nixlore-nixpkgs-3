From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 18:51:48 +0000
Message-ID: <44239.rc206282698@nixpkgs.nixlore.dev>
In-Reply-To: <44239.r141668625@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.r141668625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206282698
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pre-commit/default.nix b/pkgs/development/tools/pre-commit/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, pythonPackages, pew }:
> +with pythonPackages; buildPythonApplication rec {
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
