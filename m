From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nghttpx: add module for the nghttpx proxy server
Date: Wed, 15 Nov 2017 02:45:40 +0000
Message-ID: <31680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `nghttpx` proxy was recently included in `nixpkgs` with 825c08e in the `bin` output of the `nghttp2` package. This pull request is a follow-on to that change providing a NixOS module for the `nghttpx` proxy. The `nghttpx` is useful because it handles reverse proxying both `http/1.1` and `http2` requests.

###### Things done
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This change also adds a global `uid` and `gid` for a `nghttpx` user and group as well as an integration test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31680
base-commit: 72de80fa7932d9c3162f07713e5669890007912e
