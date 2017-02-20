From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix overlays do not work as documented in nixpkgs manual
Date: Mon, 20 Feb 2017 13:49:46 +0000
Message-ID: <23016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23016
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixpkgs overlays don't work as described in the manual.  It says:

> For the second and third options, the directory should contain Nix expressions defining the overlays. Each overlay can be a file, a directory containing a default.nix, or a symlink to one of those. The expressions should follow the syntax described in Section 11.2, “Overlays Layout”.

In the PR for nixpkgs overlays it says:

> I've changed $NIXPKGS_OVERLAYS to <nixpkgs-overlays>, and ~/.nixpkgs/overlays to ~/.config/nixpkgs/overlays in order to not add more non-XDG-compliant paths.

Now if I create a file ~/.config/nixpkgs/overlays/example.nix with modifications to nixpkgs in it, these modifications get applied.  When I create a file ~/.config/nixpkgs/overlays/10-example/default.nix with the same contents, it does not get applied.

### Steps to reproduce

The following works

    $ mkdir -p ~/.config/nixpkgs/overlays/example/
    $ echo 'self: super: { helloo = self.hello; }' > ~/.config/nixpkgs/overlays/example.nix
    $ nix-env -f '<nixpkgs>' -qaA 'helloo'

The following does not work

    $ mkdir -p ~/.config/nixpkgs/overlays/example/
    $ echo 'self: super: { helloo = self.hello; }' > ~/.config/nixpkgs/overlays/example/default.nix
    $ nix-env -f '<nixpkgs>' -qaA 'helloo'

## Technical details

* System: nixos
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre101267.a9584c9"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23016
