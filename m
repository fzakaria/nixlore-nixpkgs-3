From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Thu, 04 Apr 2019 09:45:05 +0000
Message-ID: <58950.c479828364@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-479828364
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tg-x the most straightforward way is to work from a local nixpkgs checkout. Then modify the file `pkgs/development/libraries/mpir/default.nix` in some way (for example by adding a `FORCE_REBUILD=1;` line). That will force nix to rebuild it.

You can then either only build mpir using (in the root of your nixpkgs checkout) `nix build -f. mpir` or rebuild your system configuration with `nixos-rebuild -I nixpkgs=. switch`.
