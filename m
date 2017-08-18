From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Fri, 18 Aug 2017 19:29:01 +0000
Message-ID: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change updates nghttp2 to the latest stable released version, `1.24.0`. Additionally, a boolean argument, `enableApp`, is added to build nghttp2's applications (e.g: `nghttpx`, `nghttpd`, `h2load`, etc.)

###### Motivation for this change

The motivation for this change is two-fold:

1. Pick up the latest stable code for `nghttp2`.
2. Be able to build the apps provided by `nghttp2`, which is a prerequisite for a follow-on PR adding a new NixOS module for `nghttpx`.

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28376
base-commit: 095af3e63b26e4984c95de7d8a495503e6bfa605
