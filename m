From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitcoinarmory: init at 0.96.1
Date: Sun, 06 Aug 2017 06:57:40 +0000
Message-ID: <27974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27974
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a bitcoin wallet app. The original (corporate) authors abandoned it; this is instead the most active fork of it that I could find on github.

###### Things done

~~I managed to switch the libfcgi dep from inside the repository to Nix's. There are many more  lib deps that ought to be switched over still, but I don't know if they're worth it. Libfcgi was the only one tracked as a submodule, which is why I fixed that one.~~ There's still a shutdown bug, where bitcoind stays running in the background. I've filed that here: https://github.com/goatpig/BitcoinArmory/issues/287

- [ ] Tested using sandboxing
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27974
base-commit: c0fc1670f5a889a991c8ab7b035d30e3d7dbf98c
