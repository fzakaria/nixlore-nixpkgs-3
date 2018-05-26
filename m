From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 20:17:57 +0000
Message-ID: <41111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This addresses two issues:
1. the Makefile hardcodes CC=gcc so the patch updates this to ~~`CC:=gcc`~~ `CC?=gcc` - I will be emailing the author to update upstream after which I'll remove this patch
2. after I fixed that, I got a `libiconv` error which looked pretty much like the one at https://github.com/NixOS/nixpkgs/issues/2486#issue-32756599 - based on advice on irc I added `NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-liconv";`

cc @LnL7  

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41111
base-commit: 2351ad0ff9f1b3964b4f2465c54c59ba8a49a604
