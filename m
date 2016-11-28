From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Succeeding pythonPackages opencv & netcdf4 not in binary cache
Date: Mon, 28 Nov 2016 09:17:24 +0000
Message-ID: <20764.c263220190@nixpkgs.nixlore.dev>
In-Reply-To: <20764@nixpkgs.nixlore.dev>
References: <20764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20764#issuecomment-263220190
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra jobs are based on the `release*.nix` files in https://github.com/NixOS/nixpkgs/tree/master/pkgs/top-level and
https://github.com/NixOS/nixpkgs/tree/master/nixos
For example, `nixpkgs/trunk` uses `pkgs/top-level/release.nix` as can be seen at http://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-configuration.

The larger package sets, like the Python package set, and Haskell package set, are by default not build. Only packages that are depended on will be build.
