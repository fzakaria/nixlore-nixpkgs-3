From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: doc: implement related packages in the manual"
Date: Sat, 23 Dec 2017 15:46:08 +0000
Message-ID: <33006.c353732971@nixpkgs.nixlore.dev>
In-Reply-To: <33006@nixpkgs.nixlore.dev>
References: <33006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33006#issuecomment-353732971
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue as I understand it is the manual must build for all supported systems in the release.nix:

> , supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]

the manual is built from a config:

>   manual = buildFromConfig ({ pkgs, ... }: { }) (config: config.system.build.manual.manual);

and buildFromConfig builds it for every supportedSystem:

> buildFromConfig = module: sel: forAllSystems (system: hydraJob (sel (import ./lib/eval-config.nix {

where forAllSystems iterates over each supportedSystem.

Perhaps one way to handle this in the doc generation code is to handle an unsupported system and skip the package, but I don't know the best way. Out of my league too. Maybe @vcunat could provide some guidance on this.
