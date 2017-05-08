From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: enableSSL description: clarify that HTTP is disabled; #25533
Date: Mon, 08 May 2017 01:31:15 +0000
Message-ID: <25604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25604
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#25533.  I'm not the only one that's been confused by the fact that "enableSSL" also disables non-SSL; changing it would require a bit of refactoring and break backwards compatibility, so I'm taking the easy way and documenting existing behavior, along with providing @danbst's trivial workaround.

And while I really shouldn't, I find it somewhat magical that changing that description actually changes `man configuration.nix`.  That's the "testing" I did; I didn't bother with the rest since that should be the only change.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25604
base-commit: e7322f1fdfb499260541db8db6ae7f30c7039f9d
