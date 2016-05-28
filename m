From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Unity3D package
Date: Sat, 28 May 2016 22:13:51 +0000
Message-ID: <15793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15793
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Another attempt at https://github.com/NixOS/nixpkgs/issues/10452. Now Unity fully works, but requires SUID binary and also a small C `LD_PRELOAD`ed library which hack-forces Unity to believe some things about `chrome-sandbox`. To use, enable it with `programs.unity3d.enable = true` and run `unity-editor`. Compiled games can be run with `steam-run`.

Further work would be to build `libcef` by ourselves to enable userns -- then Unity wouldn't require a SUID binary (and hence NixOS module).
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15793
base-commit: 586dd54199bab702dfee73af2ac6a020f14dfcd6
