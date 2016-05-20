From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: fix SSL certificate error
Date: Fri, 20 May 2016 13:10:15 +0000
Message-ID: <15579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15579
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

When trying to run `nixos-install` from the latest unstable ISO I got `could not download https://cache.nixos.org/nix-cache-info` with an SSL error. `curl`ing this URL worked fine. The problem, IIUC, is because we don't have `SSL_CERT_FILE` set in the ISO environment, so this (patched now) code hasn't copied the CA bundle. I don't see any reason why not just use CA bundle from nixpkgs, so this patch does just that. My theory appears to be correct because exporting this variable and running `nixos-install` from an unpatched ISO also fixes this problem.

cc @aszlig as the author of https://github.com/NixOS/nixpkgs/commit/cf7f15c92ca07d2d6d249fd2965b9e1950fb11a5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15579
base-commit: f9890a0781186a09d8a4a5273a7562292a8e15f1
