From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase and kbfs versions are old and do not function
Date: Fri, 08 Feb 2019 20:00:05 +0000
Message-ID: <50999.c461928287@nixpkgs.nixlore.dev>
In-Reply-To: <50999@nixpkgs.nixlore.dev>
References: <50999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50999#issuecomment-461928287
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say you could link to the build expression within the git repo, though there is a [package search](https://nixos.org/nixos/packages.html#keybase).

What follows here are the package names linked to their build expressions.
Note that they're pinned to the released versions.

- [keybase](https://github.com/NixOS/nixpkgs/blob/release-18.09/pkgs/tools/security/keybase/default.nix)
Is https://github.com/keybase/client
- [keybase-gui](https://github.com/NixOS/nixpkgs/blob/release-18.09/pkgs/tools/security/keybase/gui.nix)
Binary form of keybase-gui (patched debian source)
- [kbfs](https://github.com/NixOS/nixpkgs/blob/release-18.09/pkgs/tools/security/kbfs/default.nix)
Is https://github.com/keybase/kbfs but we'll fix that shortly

Users of NixOS can use keybase by using the following modules in their `configuration.nix`

Links are to the NixOS options search tool.
- [`services.keybase.enable`](https://nixos.org/nixos/options.html#services.keybase.enable)
- [`services.kbfs.enable`](https://nixos.org/nixos/options.html#services.kbfs)
