From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] stdenv: Provide a way for full `set -x` debugging
Date: Tue, 19 Sep 2017 23:19:51 +0000
Message-ID: <29580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29580
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I need `set -x` all the time, and have been resorting to fairly ugly hacks to get it. @domenkozar needs it to. Re-purposing `NIX_DEBUG` as a "log-level"-style debugger seemed like a pretty non-intrusive way to achieve this.

###### Things done

I won't bother rebuilding the world just for this. But I'll be rebasing my https://github.com/NixOS/nixpkgs/pull/26805 on top of it.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

N.B. I often rebase my PRs on top of each other---they either depend or it's easier to chain rebase if the history is already linear-- \-and this one landed on https://github.com/NixOS/nixpkgs/pull/29610. Just look the last 4 commits.

CC @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29580
base-commit: 332dc7c719f805812eb5f33ab3e4670bb5b10d69
