From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 18 Sep 2018 16:53:41 +0000
Message-ID: <46667.rc218511951@nixpkgs.nixlore.dev>
In-Reply-To: <46667.r156467088@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.r156467088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r218511951
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix b/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchgit
> +, cmake, pkgconfig
> +, python, numpy

Don't pass in attributes of the Python package set. Instead pass in `pythonPackages` and use its attributes, or pass in `python`, and use `python.pkgs`' attributes.
