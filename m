From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mbedtls: 2.3.0 -> 2.4.0
Date: Sun, 11 Dec 2016 08:09:51 +0000
Message-ID: <21056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21056
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is a bug in mbedtls 2.3.0: https://github.com/ARMmbed/mbedtls/issues/522

This bug prohibits me from building Neko 2.1.0. With an upgraded mbedtls I can build both Neko 2.1.0 and Haxe 3.1.3 on both Linux and Darwin (which is currently unsupported).

Next steps:
- https://github.com/boronine/nixpkgs/tree/neko-2.1.0
- https://github.com/boronine/nixpkgs/tree/haxe-enable-darwin

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21056
base-commit: f9281609aef096cac905cd1081aacc9193ad273f
