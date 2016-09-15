From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mongodb service: Add test case and fix default storage engine on i686
Date: Thu, 15 Sep 2016 07:17:13 +0000
Message-ID: <18622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18622
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As reported in #18209, the pump.io release test uses MongoDB and [fails on i686-linux](http://hydra.nixos.org/build/40183334).

This is because MongoDB set their default storage engine to something that doesn't work on i686.

Now I imagine that most serious mongoers would be using 64-bit systems, but it would be kinder to users who are testing things, etc, if it just worked by default on all linux systems. So the first commit does that.

The second commit is a simple test case for the NixOS mongodb service.
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- Note: I actually tested off the nixos-unstable branch (binary caches), then rebased to master. Both x86_64-linux and i686-linux systems were tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18622
base-commit: 92a7e574ef0cc3002f377246d73500d768e225ce
