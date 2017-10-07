From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ecryptfs module: init
Date: Sat, 07 Oct 2017 15:37:25 +0000
Message-ID: <30195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30195
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, ecryptfs support is coupled to `security.pam.enableEcryptfs`, but one might want to use ecryptfs without enabling the PAM functionality. This PR splits it out into a `boot.supportedFilesystems` switch.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested via `tests/ecryptfs.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 - [ ] Extend it to work with `boot.initrd.supportedFilesystems` too (?)
 - [ ] Write an additional NixOS test for this functionality, separate from the current `tests/ecryptfs.nix` (?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30195
base-commit: 04ce72e40e91e285ab38eb65cacaf1d826fa9a20
