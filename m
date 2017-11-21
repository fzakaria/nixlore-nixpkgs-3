From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: enableParallelBuilding now effective
Date: Tue, 21 Nov 2017 07:53:06 +0000
Message-ID: <31887.c345944811@nixpkgs.nixlore.dev>
In-Reply-To: <31887@nixpkgs.nixlore.dev>
References: <31887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31887#issuecomment-345944811
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried with nix.buildCores set to 4 on nixos-unstable within a nix-shell and I don't know why but it dosn't work I get during the buildPhase:
`build flags: -j1 -l1 SHELL=/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/bash O=\$\(buildRoot\) ARCH=x86_64 KBUILD_BUILD_VERSION=1-NixOS bzImage vmlinux modules KBUILD_BUILD_TIMESTAMP=jeu.\ janv.\ \ 1\ 00:00:01\ UTC\ 1970 KBUILD_BUILD_TIMESTAMP=jeu.\ janv.\ \ 1\ 00:00:01\ UTC\ 1970`

EDIT: I guess it has to export NIX_BUILD_CORES else it will default to one.
