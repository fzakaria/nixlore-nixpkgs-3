From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postgis: fix build after output splits
Date: Sun, 15 May 2016 00:47:27 +0000
Message-ID: <15470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15470
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ x] NixOS
  - [ ] OS X
  - [ x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes issue #15236

Two changes were needed:
- pg_config from postgresql package wasn't reporting the correct location for
  the pgxs extension system, after the output split
- json_c is now split in dev and out outputs, postgis configure doesn't find the
  library location properly

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15470
base-commit: 229e544148551d4ef7a98506e86f25dd673bb479
