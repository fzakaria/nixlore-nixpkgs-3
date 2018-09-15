From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dell XPS 13 models need blacklisted Nouveau
Date: Sat, 15 Sep 2018 07:11:03 +0000
Message-ID: <46686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46686
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hey I have been stumbling around for a few weeks now trying to fix my wake from suspend issues.
It usually presents itself as closing and opening the lid, which results in the screen not waking properly.

This can be resolved by blacklisting "nouveau" from kernelModules.
Various other XPS issues are also present as a result of insufficient kernel modules being detected when creating hardware-configuration.nix
These can be fixed by adding the list of modules seen on Arch's XPS 13 page.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46686
