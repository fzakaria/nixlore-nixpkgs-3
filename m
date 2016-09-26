From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 2 versions of `avy` in my Emacs load-path
Date: Mon, 26 Sep 2016 11:42:30 +0000
Message-ID: <18976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18976
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If Emacs is built with `melpaStablePackages.avy`, the Emacs' load-path contains 2 versions of `avy`:
- avy-3.0.0 (from https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/emacs-packages.nix#L261)
- avy-4.0.0 (from https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix)

I don't understand the purpose of `emacs-packages.nix`, but removing the block defining `avy-3.0.0` solves the problem for me.
## Technical details
- System: NixOS: `channels/16.09`

/cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18976
