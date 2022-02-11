From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Fri, 11 Feb 2022 13:52:21 +0000
Message-ID: <74148.c1036235004@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-1036235004
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a NUR package for OneAPI: https://github.com/Gricad/nur-packages/blob/master/pkgs/intel/oneapi.nix
It may still need some improvements, but I managed to use it to re-compile the package of a modlecular dynamics software (Lammps) to use the Intel compiler and Intel MPI:
https://github.com/Gricad/nur-packages/tree/master/pkgs/lammps (tested, runs OK on two 32 cores nodes)

My `intel-oneapi` package needs to be compiled with "sandbox=false", I have to investigate to fix this; but I'm wondering what else could prevent it from going one day into the official nixpkgs repository...
