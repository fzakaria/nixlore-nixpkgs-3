From: "pille" <pille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for booting ISO image via grub
Date: Wed, 09 Oct 2019 16:39:18 +0000
Message-ID: <70859.c540084218@nixpkgs.nixlore.dev>
In-Reply-To: <70859@nixpkgs.nixlore.dev>
References: <70859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70859#issuecomment-540084218
X-GitHub-Login: pille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was adding a short paragraph to the manual on how to use what you've developed with #67627.
i tried building the manual to review my changes, but it failed:
```
pille@saba ~ % cd /tmp/nixpkgs/nixos/doc/manual 
pille@saba manual % make                                                                                                                                                                                                                                               (git)[grub-loopback.cfg-iso-doc(4450)| U116]
nix-build ../../release.nix \
	--attr manualGeneratedSources.x86_64-linux \
	--out-link ./generated
error: value is an integer while a list was expected, at /tmp/nixpkgs/nixos/doc/manual/default.nix:14:48
(use '--show-trace' to show detailed location information)
make: *** [Makefile:28: generated] Error 1
pille@saba manual [2] % nix-build ../../release.nix \                                                                                                                                                                                                                  (git)[grub-loopback.cfg-iso-doc(4450)| U116]
                --attr manualGeneratedSources.x86_64-linux \
                --out-link ./generated --show-trace
[1]    64735 abort (core dumped)  nix-build ../../release.nix --attr manualGeneratedSources.x86_64-linux   
pille@saba manual [134] %                                                                                                                                                                                                                                              (git)[grub-loopback.cfg-iso-doc(4450)| U116]
```
i was running this on a sabayon machine via their `nix` package https://packages.sabayon.org/show/nix,227342,sabayonlinux.org,amd64,5,standard, so this may be out of scope.
