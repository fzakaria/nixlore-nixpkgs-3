From: "frankbo" <frankbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] profanity support for unix
Date: Thu, 31 Aug 2017 19:49:26 +0000
Message-ID: <28804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28804
X-GitHub-Login: frankbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to be able to use profanity for MacOS (in that case 10.12.6 Sierra). Currently it is only available for Linux

###### Things done
It is really confusing what is behind the `platforms` variable. I tried switching `platforms.linux` to `platforms.unix` (maybe there is an option to be more specific). When i ran `nix-build -A profanity` nix told me that `libmesode` is not availble for unix, so i upgraded the platforms there as well.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28804
base-commit: 91054336ce8fcaedb5d98a4b53f177b52f63d0d6
