From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackagesNg.htmlize is broken
Date: Tue, 24 May 2016 14:54:42 +0000
Message-ID: <15670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15670
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On current (24.4.2016) nixos-unstable, emacsPackagesNg.htmlize is broken due to wrong sha hash.
### Steps to reproduce

`nix-env -iA nixos.emacsPackagesNg.htmlize`

output:

```
installing ‘emacs-htmlize-20130207.1502’
these derivations will be built:
  /nix/store/bg3fr2lh6nraxpbpx1xwg8h9z69ysi3z-htmlize-aa6e2f6.drv
  /nix/store/k691rnvlphhp43l249x9siv206a3w03d-htmlize.drv
  /nix/store/2zr4ik86grl5ac03wsbr1h3zxaw7zz76-emacs-htmlize-20130207.1502.drv
building path(s) ‘/nix/store/18pd42k4vzmm9dwvdz8408384k5xwd77-htmlize-aa6e2f6’
building path(s) ‘/nix/store/byjk2iflsp7lgkgyzzi389w42gzh7r6g-htmlize’
exporting http://fly.srk.fer.hr/~hniksic/emacs/htmlize.git (rev aa6e2f6dba6fdfa200c7c55efe29ff63380eac8f) into /nix/store/18pd42k4vzmm9dwvdz8408384k5xwd77-htmlize-aa6e2f6
Initialized empty Git repository in /nix/store/18pd42k4vzmm9dwvdz8408384k5xwd77-htmlize-aa6e2f6/.git/

trying https://raw.githubusercontent.com/milkypostman/melpa/5805575f353c14a62d00543a23eb4c638d9d52dc/recipes/htmlize
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0fatal: dumb http transport does not support --depth
100    81  100    81    0     0    362      0 --:--:-- --:--:-- --:--:--   366
error: inflate: data stream error (incorrect header check)
error: inflate: data stream error (incorrect header check)
error: inflate: data stream error (incorrect header check)
error: inflate: data stream error (incorrect header check)
From http://fly.srk.fer.hr/~hniksic/emacs/htmlize
 * [new branch]      master     -> origin/master
 * [new branch]      stable     -> origin/stable
 * [new tag]         release/0.33 -> release/0.33
 * [new tag]         release/0.34 -> release/0.34
 * [new tag]         release/0.45 -> release/0.45
 * [new tag]         release/0.50 -> release/0.50
 * [new tag]         release/0.55 -> release/0.55
 * [new tag]         release/0.57 -> release/0.57
 * [new tag]         release/0.62 -> release/0.62
 * [new tag]         release/0.64 -> release/0.64
 * [new tag]         release/0.65 -> release/0.65
 * [new tag]         release/0.67 -> release/0.67
 * [new tag]         release/0.7 -> release/0.7
 * [new tag]         release/1.0 -> release/1.0
 * [new tag]         release/1.12 -> release/1.12
 * [new tag]         release/1.16 -> release/1.16
 * [new tag]         release/1.27 -> release/1.27
 * [new tag]         release/1.28 -> release/1.28
 * [new tag]         release/1.34 -> release/1.34
 * [new tag]         release/1.36 -> release/1.36
 * [new tag]         release/1.37 -> release/1.37
 * [new tag]         release/1.38 -> release/1.38
 * [new tag]         release/1.39 -> release/1.39
 * [new tag]         release/1.4 -> release/1.4
 * [new tag]         release/1.40 -> release/1.40
 * [new tag]         release/1.41 -> release/1.41
 * [new tag]         release/1.42 -> release/1.42
 * [new tag]         release/1.43 -> release/1.43
 * [new tag]         release/1.44 -> release/1.44
 * [new tag]         release/1.45 -> release/1.45
 * [new tag]         release/1.46 -> release/1.46
 * [new tag]         release/1.47 -> release/1.47
Switched to a new branch 'fetchgit'
removing `.git'...
output path ‘/nix/store/18pd42k4vzmm9dwvdz8408384k5xwd77-htmlize-aa6e2f6’ has r:sha256 hash ‘1vkqxgirc82vc44g7xhhr041arf93yirjin3h144kjyfkgkplnkp’ when ‘0lc2j0zifjwzab2khwmd769i5497ddx28rb96y6zv2k261xziyla’ was expected
cannot build derivation ‘/nix/store/2zr4ik86grl5ac03wsbr1h3zxaw7zz76-emacs-htmlize-20130207.1502.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2zr4ik86grl5ac03wsbr1h3zxaw7zz76-emacs-htmlize-20130207.1502.drv’ failed
```
## Technical details
- System: NixOS (unstable, cc41cb30e33a071e4e5e86d277579fc02d0bf7de)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre83955.cc41cb3 (NixOS)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15670
