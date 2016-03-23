From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lens-4.12.3 broken using ghc-7.10.3
Date: Wed, 23 Mar 2016 14:52:49 +0000
Message-ID: <14162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14162
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- System: gentoo
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre78971.5bb0aa3
## Describe your issue here

The package lens_4_12_3 fails to build with the following error:
```
Building lens-4.12.3...
Preprocessing library lens-4.12.3...
...
[18 of 81] Compiling Control.Lens.Internal.Fold ( src/Control/Lens/Internal/Fold.hs, dist/build/Control/Lens/Internal/Fold.o )

src/Control/Lens/Internal/Fold.hs:223:21:
    Ambiguous occurrence ‘ReifiedMonoid’
    It could refer to either ‘Control.Lens.Internal.Fold.ReifiedMonoid’,
                             defined at src/Control/Lens/Internal/Fold.hs:221:1
                          or ‘Data.Reflection.ReifiedMonoid’,
                             imported from ‘Data.Reflection’ at src/Control/Lens/Internal/Fold.hs:39:1-22
...
```
### Expected result

lens builds successfully
### Actual result

lens build fails
### Steps to reproduce

`$ nix-env -f '<nixpkgs>' -iA haskellPackages.lens_4_12_3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14162
