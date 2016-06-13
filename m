From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating to latest unstable causes git-annex, yesod (+deps) and some others to build from source
Date: Mon, 13 Jun 2016 15:04:40 +0000
Message-ID: <16210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16210
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild` causes `yesod` plus some dependencies and `git-annex` to be rebuild on my machine.

I tried to build them on some VMs I have in the cloud of my uni, which succeeded but couldn't be used because of some certificate stuff. I tried everything from nix-copy-closure over nix-serve to nixos-rebuild with appropriate flags for remote builds, including adding some signing keys which then couldn't be used because the remote system cannot find them and some other shit that does not work (I'm really angry right now and I really have to watch my language while writing this).
### Steps to reproduce

For me: `nixos-rebuild build` on latest unstable ... and watching my notebook getting grilled.
## Technical details
- System: 16.09pre84107.be5b596 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85228.c3d5a0a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16210
