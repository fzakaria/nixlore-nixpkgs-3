From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: improve our downstream patch situation
Date: Thu, 06 Aug 2020 09:25:31 +0000
Message-ID: <80038.c669817951@nixpkgs.nixlore.dev>
In-Reply-To: <80038@nixpkgs.nixlore.dev>
References: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-669817951
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI; I am currently running a systemd that only requires 1 patch in `path-util.h`: 

https://github.com/arianvp/server-optimised-nixos/blob/master/overlays/systemd.nix

Biggest difference is that I install all systemd build outputs in their expected locations; and actually include _all_ systemd units by default:
https://github.com/arianvp/server-optimised-nixos/blob/master/modules/systemd.nix#L251-L254

I then disable the units I don't need in NixOS config:
https://github.com/arianvp/server-optimised-nixos/blob/master/modules/stage-1.nix#L84-L114


This is a slight inversion of what we have in NixOS; where we have an explicit allow-list; instead of just setting `enable = false` on units that are unused. But it leads to a cleaner approach that requires no patches to upstream's build system

I'll see how usable this is in NixOS tree.
