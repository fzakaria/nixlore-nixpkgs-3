From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfce.terminal: 0.6.3 -> 0.8.5.1
Date: Wed, 21 Jun 2017 11:11:32 +0000
Message-ID: <26742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26742
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This is my first (possible) contribution to nixpkgs, so be aware of any beginner mistakes.

Particular doubts that I have are:

* The upgrade pulls in vte-2.91; taking a look at how nixpkgs deals with vte-2.90 I have made yet another duplicate of the vte library. So now there's the default, 2.90 (used by a few other packages still) and 2.91. I have the feeling a deduplication is in order, but I'm not sure which one it is.
* The new file for vte 2.91 was created with the user-pattern copy/paste/adapt - I do not pretend to fully understand what I've built.
* VTE 2.91 adds the following 2 `propagatedBuildInputs`: pcre2 & gnutls. As far as I understand this might be not good practice. The reason I've added them is because `pkg-config`, when run in the build context of `xfce.terminal`, cannot otherwise find the package `vte-2.91` because of a dependency error. Someone more

Feel free to clean up my work or point me in the right direction for doing so. If nothing else, this PR might serve as a point of reference for someone else doing it right.



###### Motivation for this change

Motivated by 0.6.3 being several years old



###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26742
base-commit: d3ceaccb42cb1b02c035ba1edc7e09e74bfbe004
