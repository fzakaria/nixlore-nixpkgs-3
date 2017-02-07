From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Tue, 07 Feb 2017 15:35:00 +0000
Message-ID: <22297.c278036379@nixpkgs.nixlore.dev>
In-Reply-To: <22297@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#issuecomment-278036379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nand0p 
In case a Python package is called from `python-packages.nix`, the package expression should have as parameters the individual packages that it needs.

In case a Python application is called from `all-packages.nix`, the package expression should have as as parameters the Python interpreter (`python`, so you use `python.pkgs` or `python.withPackages`), or the Python package set `pythonXXPackages`.
