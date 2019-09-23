From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 23 Sep 2019 16:13:17 +0000
Message-ID: <67187.c534171275@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-534171275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm testing the build of this as well, and I noticed when enabling `make check`, it doesn't use all the cores. Now I see that in this documentation https://github.com/Intel-HLS/TileDB/wiki/Building-TileDB we can use `-j` to set the number of parallel cores. Is there a corresponding setting here for Nix builds when using `make check`? Because all my other builds use all cores when monitoring htop.


You want `enableParallelBuilding = true;` in the expression. This should pass `-j $NIX_BUILD_CORES` to nix-build. https://nixos.org/nix/manual/#chap-tuning-cores-and-jobs for more info
