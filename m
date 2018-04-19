From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ios-sdk-pkgs: Init from iOS SDK from XCode
Date: Thu, 19 Apr 2018 20:25:01 +0000
Message-ID: <39172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39172
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is basically a rewrite of the existing iOS support to take advantage of the new cross compilation infrastructure.

Limitations/issues:

 * Currently the SDK is used impurely but I want to eventually have the user import the SDK into the store and use it purely.
 * SDK versions newer than 10.3 are not supported. These will require a newer `cctools` which has it's `.tbd` linking support split out into `libtapi` which seems hard to build.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @ElvishJerricco @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39172
base-commit: eb0943feb08078e94b34e377af094fcf3a036330
