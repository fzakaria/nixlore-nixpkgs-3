From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mayavi: update from Python 2 to Python 3 (and switch from wxPython to pyqt5)
Date: Tue, 14 Apr 2020 16:32:13 +0000
Message-ID: <85171.rc408274737@nixpkgs.nixlore.dev>
In-Reply-To: <85171.patch.9b83c440f67d@nixpkgs.nixlore.dev>
References: <85171@nixpkgs.nixlore.dev> <85171.patch.9b83c440f67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85171#discussion_r408274737
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
> @@ -1,37 +1,43 @@
> -{ stdenv, fetchPypi, buildPythonPackage
> -, wxPython, pygments, numpy, vtk, traitsui, envisage, apptools
> -, nose, mock
> -, isPy3k
> -}:
> +{ lib, pythonPackages, wrapQtAppsHook }:

Do *not* pass in `pythonPackages` in `python-modules`; always have parameters for the individual packages.
