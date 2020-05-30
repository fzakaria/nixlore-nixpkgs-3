From: "Lykathia" <Lykathia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos graphical install ISO results in black screen on vmware workstation
Date: Sat, 30 May 2020 14:39:46 +0000
Message-ID: <16569.c636339863@nixpkgs.nixlore.dev>
In-Reply-To: <16569@nixpkgs.nixlore.dev>
References: <16569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16569#issuecomment-636339863
X-GitHub-Login: Lykathia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried nixos-20.03 and ran into this... however...

VMWare workstation doesn't detect the linux installation type from the ISO, so I set it to 5.x kernel and changed the boot to use UEFI (with secure boot turned off).

VMWare _also_ defaults an unknown linux VM to an incredibly low amount of ram. With the default settings I hit a black screen w/ a cursor, but after bumping up the ram to 4G it booted perfectly fine.

Looks to me like KDE was just unable to run due to too low of system resources.

So, at least w/ VMWare Workstation 15.5.2 and nixos-20.03 this is no longer an issue.
