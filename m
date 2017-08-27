From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ngrok: 1.7.1 -> 2.2.8, added ngrok1 1.1.7
Date: Sun, 27 Aug 2017 21:19:42 +0000
Message-ID: <28623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28623
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ngrok now releases a proprietary binary version (2.x). 1.1.7 can still be used
with a self-hosted ngrokd, but it won't work out of the box.

Therefore ngrok 2.2.8 is now the default for the `ngrok` package and
ngrok 1.1.7 can be installed using the `ngrok1` package.

This is related to #24612

###### Things done

* Renamed `ngrok` to `ngrok1`
* Added `ngrok` package versioned 2.2.8 and set the license to `unfree`.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@matthiasbeyer, you [suggested](https://github.com/NixOS/nixpkgs/issues/24612#issuecomment-291789706) to rename the package and add a warning. At the moment I've changed the license, is that the proper way of giving users a warning?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28623
base-commit: 20e37eea63f73126e689b3f1133e2c79c6e85d59
