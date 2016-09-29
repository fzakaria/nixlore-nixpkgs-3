From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't query attribute set emacsPackagesNg on channel branch nixos-16.09
Date: Thu, 29 Sep 2016 15:11:49 +0000
Message-ID: <19084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19084
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some sort of issue in the emacsPackagesNg in the nixos-16.09 channel that breaks querying (okay in prior nixos channel releases and nixpkgs-unstable too).
### Steps to reproduce

``` bash
nix-env --show-trace --query --available --attr-path --attr nixpkgs.emacsPackagesNg
```

```
error: while evaluating ‘override’ at /nix/store/q50r17ccfm9ip0dy7ncbfznl79w7bxyi-nixpkgs/nixpkgs/lib/customisation.nix:60:22, called from /nix/store/q50r17ccfm9ip0dy7ncbfznl79w7bxyi-nixpkgs/nixpkgs/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix:38:16:
while evaluating ‘makeOverridable’ at /nix/store/q50r17ccfm9ip0dy7ncbfznl79w7bxyi-nixpkgs/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/q50r17ccfm9ip0dy7ncbfznl79w7bxyi-nixpkgs/nixpkgs/lib/customisation.nix:60:31:
anonymous function at /nix/store/q50r17ccfm9ip0dy7ncbfznl79w7bxyi-nixpkgs/nixpkgs/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix:485:27 called with unexpected argument ‘company’, at /nix/store/q50r17ccfm9ip0dy7ncbfznl79w7bxyi-nixpkgs/nixpkgs/lib/customisation.nix:56:12
```

compare this to nxpkgs-unstable channel

``` bash
nix-env --show-trace --query --available --attr-path --attr nixpkgs-unstable.emacsPackagesNg
```

```
nixpkgs-unstable.emacsPackagesNg.emacs                            emacs-25.1
nixpkgs-unstable.emacsPackagesNg.aa-edit-mode                     emacs-aa-edit-mode-20160227.2217
nixpkgs-unstable.emacsPackagesNg.abc-mode                         emacs-abc-mode-20140225.944
...
```
## Technical details
- System: CentOS release 6.7 (Final) (also in my friend's NixOS 16.09beta480)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: 16.09pre91019.8d0901c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19084
