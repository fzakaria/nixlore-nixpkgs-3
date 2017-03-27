From: "DmitryTsygankov" <DmitryTsygankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitcoin-unlimited: init at 1.0.1.3
Date: Mon, 27 Mar 2017 06:54:24 +0000
Message-ID: <24378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24378
X-GitHub-Login: DmitryTsygankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the Bitcoin Unlimited client to the altcoins directory, so that all sides of the Bitcoin scaling debate are represented.

###### Motivation for this change

There is a scaling debate going on in Bitcoin. Bitcoin Core and Bitcoin Unlimited are the two most popular reference clients representing the two sides of the debate.
The currently less popular bitcoin-classic and bitcoin-xt are already in the package repository, it's time to add bitcoin-unlimited.
The bitcoin-unlimited package code is mostly a copy of bitcoin-classic, with appropriate modifications for the source repository, and version tags.
Was able to build and install the package on a NixOS machine, then run the GUI client & download the first few blocks of the blockchain.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24378
base-commit: 5dda5a2ea2a9eaf78e70a003b68f606c520ce464
