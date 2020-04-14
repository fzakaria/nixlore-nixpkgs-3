From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mayavi: update from Python 2 to Python 3 (and switch from wxPython to pyqt5)
Date: Tue, 14 Apr 2020 16:45:23 +0000
Message-ID: <85171.rc408283448@nixpkgs.nixlore.dev>
In-Reply-To: <85171.rc408274737@nixpkgs.nixlore.dev>
References: <85171@nixpkgs.nixlore.dev> <85171.rc408274737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85171#discussion_r408283448
X-GitHub-Login: bcdarwin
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

Sorry, this is how the other Python packages using `pkgs.libsForQt5.callPackage` are currently structured.  Fixed.
