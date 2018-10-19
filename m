From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Backports misc. fixes for the new ofborg eval time checks
Date: Fri, 19 Oct 2018 01:18:08 +0000
Message-ID: <48692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48692
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The new ofborg check (named grahamcofborg-eval-package-list-no-aliases) currently fails on release-18.09.

![image](https://user-images.githubusercontent.com/132835/47192329-9a87c680-d31a-11e8-95e1-c296813df3cf.png)

This PR aims to correct this.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ✔️ `time env -i nix-env --query --available --json --file . --arg config '{ allowAliases = false; }'`
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @ryantm

in f91a79e there were changes to `pkgs/misc/vim-plugins/default.nix` which didn't seem to be needed. I have **not** backported those changes. Any explanations to help figure out whether they should have been needed?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48692
base-commit: 9779809e0509f4e31280c986cf8c0dbc6f832737
