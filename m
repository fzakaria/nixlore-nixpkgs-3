From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Wed, 08 May 2019 19:40:26 +0000
Message-ID: <61094.rc282218250@nixpkgs.nixlore.dev>
In-Reply-To: <61094.patch.7531dc436656@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.patch.7531dc436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r282218250
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macropy/default.nix b/pkgs/development/python-modules/macropy/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, python
> +, isPy27
> +, pinqSupport ? true, sqlalchemy

*comment:* I don't think we should pull in extras by default unless they were in `install_requires`.
However this is done to the packagers discretion everywhere already, but it does have some drawbacks.

Wish there was a better way to declare optional dependencies for python in nixpkgs.
