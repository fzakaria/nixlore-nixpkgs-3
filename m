From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: declaratively specify gcroots in NixOS
Date: Fri, 05 Jan 2018 22:03:56 +0000
Message-ID: <33486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33486
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A NixOS option of the form nix.gc.roots = [ ] would be a nice way to give a list of packages / derivations that won't be garbage collected.  The packages listed there would be added to the /nix/var/nix/gcroots directory on each nixos-rebuild.

Workaround until then: symlink /nix/var/nix/gcroots/foo to /etc/gcroots, and then put the things you want to not be garbage collected in /etc/gcroots with environment.etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33486
