From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: old-locale collision under ghcjs
Date: Sun, 27 Nov 2016 21:41:05 +0000
Message-ID: <20757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20757
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`old-locale` is causing conflicts in the store.

### Steps to reproduce
`nix-shell -p "haskell.packages.ghcjs.ghcWithPackages (pkgs: with pkgs; [ old-locale ])"`

```bash
λ Davids-MacBook-Pro-3 Desktop → nix-shell -p "haskell.packages.ghcjs.ghcWithPackages (pkgs: with pkgs; [ old-locale ])"
these derivations will be built:
  /nix/store/zvivws0sj3077jiziyf205h3a3dm55l5-ghcjs-0.2.0-with-packages.drv
building path(s) ‘/nix/store/89qfaysx65dfl6mn87f8gzxw0vrr65x5-ghcjs-0.2.0-with-packages’
collision between `/nix/store/3mspz6k2qrjlryj3xldj28a2nxqzfm2s-ghcjs-0.2.0/lib/ghcjs-0.2.0/old-locale-1.0.0.7/System/Locale.js_dyn_hi' and `/nix/store/1ly53qyf0g39h5220lyskyr3w91s0iw3-old-locale-1.0.0.7/lib/ghcjs-0.2.0/old-locale-1.0.0.7/System/Locale.js_dyn_hi'
builder for ‘/nix/store/zvivws0sj3077jiziyf205h3a3dm55l5-ghcjs-0.2.0-with-packages.drv’ failed with exit code 25
error: build of ‘/nix/store/zvivws0sj3077jiziyf205h3a3dm55l5-ghcjs-0.2.0-with-packages.drv’ failed
/Users/dmj/.nix-profile/bin/nix-shell: failed to build all dependencies
```


## Technical details

* System: `OSX 10.11.6`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03pre-git`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20757
