From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal iso can't reconfigure itself without internet
Date: Thu, 30 Apr 2015 15:02:57 +0000
Message-ID: <7648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7648
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
1. download https://nixos.org/releases/nixos/latest-iso-minimal-x86_64-linux
2. start a VM with it as the boot cd
3. log in as root
4. run `nixos-rebuild switch`

=> downloads and builds a bunch of stuff, including building manpages.

@edolstra thoughts? It would be great to be able to change the configuration.nix so you can enable ssh, add a user etc for install or testing purposes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7648
