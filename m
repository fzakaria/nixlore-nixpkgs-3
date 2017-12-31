From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] john: Fix extra utility programs
Date: Sun, 31 Dec 2017 23:57:50 +0000
Message-ID: <33257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33257
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `john` package includes a number of extra utilities, mostly of the form "x2john" where "x" is some password file format. These are written either in python, perl, or included in the "john" executable and available when called through a symlink.

This commit (mostly) fixes these utilities. Previously, the symlinks were not included, and the perl/python scripts wouldn't run since they didn't have correct shebang lines or dependencies. This should correct that.

One important note is that some utilities have versions written in multiple languages (for whatever reason). For example, aix2john.pl and aix2john.py, as well as dmg2john and dmg2john.py. The previous build script would strip off the .{pl,py} extension of python and perl scripts, which would clobber these identically named utilities. I've left the .{pl,py} extensions as-is in my commit.

Finally, I've left a TODO in for a couple of utilities (radius2john.pl and lion2john-alt.pl) that are still not working, because their dependencies are not packaged in nixpkgs.

CC @offline

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33257
base-commit: 8d2b39fccabb4caa5fd9c44f7153adc78654e753
