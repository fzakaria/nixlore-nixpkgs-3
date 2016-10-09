From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm-3.8: Fix clang build on non-darwin.
Date: Sun, 09 Oct 2016 14:41:53 +0000
Message-ID: <19393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19393
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

LLVM 3.8 no longer builds on NixOS or Linux after 7b9d3f860588c5157ec9cb2a325e9e16a2ab6e17
due to the postInstall referencing something that only is created on Darwin.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

'set-xcode-analyzer' is only installed on APPLE.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19393
base-commit: 717ff85b14074c1a01b6ce7275e6dc727094a05a
