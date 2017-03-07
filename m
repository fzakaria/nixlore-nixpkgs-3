From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set man page path correctly
Date: Tue, 07 Mar 2017 15:00:29 +0000
Message-ID: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

None of the nix-related command line tools (nix-build, nix-shell, etc) had command line help for me out of the box.  This made it VERY user-unfriendly.  Running `nix-shell --help` would give an error `No manual entry for nix-shell`.

### Steps to reproduce

It's been awhile since I installed nix so I don't remember exactly how I did it, but I think it was a pretty normal installation.  I was sourcing `$HOME/.nix-profile/etc/profile.d/nix.sh` in my `.zshrc` file, but apparently that does not set MANPATH appropriately.

Manually adding `~/.nix-profile/share/man` to my MANPATH fixed the problem, but this should probably be done out of the box.

## Technical details

* System: OS X El Capitan Version 10.11.6
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre102350.fa03b82

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23601
