From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mattermost: 4.8.0 -> 4.10.0
Date: Wed, 16 May 2018 18:28:21 +0000
Message-ID: <40603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40603
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. new version
2. We were compiling the server and then overwriting it with a binary from the binary distribution. See https://github.com/NixOS/nixpkgs/pull/39876 for details.

In the future, we should figure out how to build the webapp instead of using the binary distribution. I attempted this and opened this issue regarding building the webapp:

https://github.com/mattermost/mattermost-server/issues/8806

cc @Mic92 for review

###### Things done

- [x] rewrote derivation as two separate derivations combined with buildEnv
- [x] tested NixOS service

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40603
base-commit: 136f1c470665a9328bb4120f3a4d9af774dadb2d
