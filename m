From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgmanage: init at 10.0.2 & deprecate postage
Date: Fri, 24 Nov 2017 16:05:10 +0000
Message-ID: <32006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32006
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 @fpletz @Mic92 @vcunat this is a new attempt at my previous https://github.com/NixOS/nixpkgs/pull/31241 which doesn't break 17.09 compatibility:

###### Motivation for this change

postage is no longer maintained and has been replaced by the identical pgmanage. See:

https://github.com/workflowproducts/postage#postage-has-been-replaced-with-pgmanage

This patch introduces the new `pgmanage` package and module but leaves the existing `postage` package and module intact so that we don't break compatibility with existing 17.09 configurations.

We do emit a warning advising users to upgrade to `pgmanage`.

Note that in 18.03 enabling the `services.postage.enable` option will [cause an assertion error to be thrown](https://github.com/NixOS/nixpkgs/blob/9a1534496a0f2d8c6f10ebe7e4c75970d77ef28d/nixos/modules/services/databases/pgmanage.nix#L188) instructing users to change to `pgmanage`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32006
base-commit: 7f6f0c49f0e8d24346bd32c3dec20cc60108a005
