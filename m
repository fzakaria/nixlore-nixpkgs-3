From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdf-tools doesn't build epdfinfo binary
Date: Mon, 01 Jan 2018 20:52:26 +0000
Message-ID: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With my emacs configuration:

```
  ((emacsPackagesNgGen emacs).emacsWithPackages (epkgs: [
    epkgs.elpaPackages.exwm
    epkgs.melpaPackages.counsel-projectile
    epkgs.melpaPackages.general
    epkgs.melpaPackages.nix-sandbox
    epkgs.melpaStablePackages.counsel
    epkgs.melpaStablePackages.emojify
    epkgs.melpaStablePackages.evil
    epkgs.melpaStablePackages.evil-escape
    epkgs.melpaStablePackages.evil-magit
    epkgs.melpaStablePackages.evil-surround
    epkgs.melpaStablePackages.eyebrowse
    epkgs.melpaStablePackages.flycheck-haskell
    epkgs.melpaStablePackages.haskell-mode
    epkgs.melpaStablePackages.magit
    epkgs.melpaStablePackages.markdown-mode
    epkgs.melpaStablePackages.nix-mode
    epkgs.melpaStablePackages.nixos-options
    epkgs.melpaStablePackages.pdf-tools
    epkgs.melpaStablePackages.projectile
    epkgs.melpaStablePackages.py-autopep8
    epkgs.melpaStablePackages.smart-mode-line
    epkgs.melpaStablePackages.typo
    epkgs.melpaStablePackages.weechat
    epkgs.melpaStablePackages.yaml-mode
    ]))
```

I get an emacs-pdf-tools directory under `/nix/store`, but his doesn't contain the necessary `epdfinfo` binary.

### Steps to reproduce

See above.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 18.03pre123588.ade98dc442e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre123588.ade98dc442e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33296
