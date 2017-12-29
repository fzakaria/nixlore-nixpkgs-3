From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: init at 0.1.0
Date: Fri, 29 Dec 2017 17:11:45 +0000
Message-ID: <33174.rc159083763@nixpkgs.nixlore.dev>
In-Reply-To: <33174.patch.7e20ba95151b@nixpkgs.nixlore.dev>
References: <33174@nixpkgs.nixlore.dev> <33174.patch.7e20ba95151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33174#discussion_r159083763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, ninja, meson, pkgconfig, gcc7, nixUnstable, isPy3k }:
> +
> +assert isPy3k;
> +
> +stdenv.mkDerivation rec {

Please mark it as a Python module. It can be marked as a module with `toPythonModule`. This is needed e.g. for `python.buildEnv`.
