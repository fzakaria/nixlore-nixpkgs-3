From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub output changed -- cannot build lua-mode
Date: Sat, 26 Jan 2019 22:10:22 +0000
Message-ID: <54641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54641
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I cannot install `emacsPackagesNg.melpaPackages.lua-mode` anymore. I am pretty sure it worked on an another machine a couple of weeks ago. Interestingly the `src` definition was last modified over 10 months ago in b801736. The revision before that fails to build too so the issue seems to be tied to the upstream repository.

It seams to me that the archive downloaded by `fetchFromGitHub` itself has changed. I don't know if such breakages are meant to happen but it worries me a bit. If it is something that worth more investigation I may be able to pull the archive having the correct checksum from an another machine to check how the newer one differs from it.

### Steps to reproduce

The following command fails to run on a fresh (d359b5d)  nixpkgs local checkout and on `release-18.09`:
```
nix-build ./. -A emacsPackagesNg.melpaPackages.lua-mode
these derivations will be built:
  /nix/store/bhq7kby9lyyv9vgdf1683kw2ckn6akgw-source.drv
  /nix/store/v4il31qzhry1spkj3p5kh80igd4w8fz8-recipe.drv
  /nix/store/p51ydqzrlv3wv57q1vcvd93y36hb8hi0-emacs-lua-mode-20180323.321.drv
building '/nix/store/v4il31qzhry1spkj3p5kh80igd4w8fz8-recipe.drv'...
building '/nix/store/bhq7kby9lyyv9vgdf1683kw2ckn6akgw-source.drv'...

trying https://github.com/immerrr/lua-mode/archive/99312b8d6c500ba3067da6d81efcfbbea05a1cbd.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://raw.githubusercontent.com/milkypostman/melpa/ca7bf43ef8893bf04e9658390e306ef69e80a156/recipes/lua-mode
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   158    0   158    0     0    511      0 --:--:-- --:--:-- --:--:--   511
100    54  100    54    0     0    134      0 --:--:-- --:--:-- --:--:--   134
100 35311    0 35311    0     0  37013      0 --:--:-- --:--:-- --:--:-- 21.0M
unpacking source archive /build/99312b8d6c500ba3067da6d81efcfbbea05a1cbd.tar.gz
fixed-output derivation produced path '/nix/store/7kw98xzwm0l6dqqmk32x8xpyc82f03y1-source' with sha256 hash '1gi8k2yydwm1knq4pgmn6dp92g97av4ncb6acrnz07iba2r34dyn' instead of the expected hash '04m9njcpdmar3njjz4x2qq26xk0k6qprcfzx8whlmvapqf8w19iz'
cannot build derivation '/nix/store/p51ydqzrlv3wv57q1vcvd93y36hb8hi0-emacs-lua-mode-20180323.321.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p51ydqzrlv3wv57q1vcvd93y36hb8hi0-emacs-lua-mode-20180323.321.drv' failed
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.17, NixOS, 18.09.1985.749a3a0d00b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-unstable-19.03pre166987.bc41317e243, nixos-18.09.1922.97e0d53d669, blox, home-manager-18.09, mozilla, nixos-hardware"`
 - channels(vlaci): `"mozilla, nixos-unstable-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54641
