From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openocd: externalize jimtcl and libjaylink dependencies
Date: Sat, 10 Sep 2016 19:46:03 +0000
Message-ID: <18492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18492
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was working on bumping openocd to 0.90, but was beaten to it. Absent from the recent changes are the externalization of the jimtcl and libjaylink dependencies, so here they are.

There's a FIXME in here that ought to be addressed before committing. I couldn't figure out how to get the propagatedBuildInputs included automatically in the link step, so I had to add in the `-l<lib>` flags manually. How do I avoid this?
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18492
base-commit: 2a2a3c796aa3e339248519ffed099525545f1b5c
