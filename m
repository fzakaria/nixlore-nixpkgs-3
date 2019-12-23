From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Mon, 23 Dec 2019 21:39:09 +0000
Message-ID: <73165.c568588017@nixpkgs.nixlore.dev>
In-Reply-To: <73165@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#issuecomment-568588017
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a weird error popping up after installing the derivation :

# Description of the error
After building & installing the game and trying to start a new campaign, I get the following popup in game and in the console :

	106.474 Error MainLoop.cpp:1195: Exception at tick 5158719: Error while running reload_script:
	filesystem error: copy_file "/nix/store/dmsmbfvhsfgybbldgsmfczy2mj8y9jkg-factorio-demo-0.17.79/share/factorio/data/base/campaigns/npe/locale/uk/npe.cfg" to "/home/sirc/.factorio/temp/currently-playing/campaign-locale/uk/npe.cfg" failed:
	Permission denied [/nix/store/dmsmbfvhsfgybbldgsmfczy2mj8y9jkg-factorio-demo-0.17.79/share/factorio/data/base/campaigns/npe/locale/uk/npe.cfg] [/home/sirc/.factorio/temp/currently-playing/campaign-locale/uk/npe.cfg]

# System
From the binary itself :

	   0.000 2019-12-23 22:20:12; Factorio 0.17.79 (build 47865, linux64, demo)

# Steps to reproduce

1. Download the nix file
2. `nix repl`
3. `pkgs = import <nixpkgs> {}`
1. `factorio = pkgs.callPackages factorio.nix {}`
1. `:i factorio`
1. `:q `
1. `factorio` (as non-root)
1. Try to launch a new campaign

# Notes
Of course, the error seems to stem from filesystem permission issues but I launch it as a normal user (the person that owns the home directory) so _is this the expected behavior ?_

Of course, launching the game as root solves the issue as expected but _should you have to launch the game as root ?_
