From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] monero-gui: init at 0.11.1.0
Date: Sat, 27 Jan 2018 00:28:17 +0000
Message-ID: <34311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34311
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Provide a user friendly interface to Monero.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binaries, [icons and translations](https://ipfs.io/ipfs/QmbzCrEanPXF1jXKWURWC4zBod7ibRf4ZL4q8o89S4K9xt)
- [x] Tested blockchain synchronization and mining
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notes on patches
- `build-wallet-rpc.patch` is based on an (yet) unreleased [commit](https://github.com/monero-project/monero/pull/2774) and is needed to build both libmonero-wallet and wallet-rpc binary at the same time.
This should be removed on the next Monero update.

- `move-log-file` changes the location of the log file to $XDG_CACHE_HOME or its equivalent on other OSes because it's hardcoded to the binary's own directory, in the nix store and therefore read-only.

- `move-translations-dir` changes the location of the translations files from the binary directory (bin/ in this case) to share/

---

cc @ehmry

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34311
base-commit: eff73c6698a88987a1feadf446da469fe7b9c431
