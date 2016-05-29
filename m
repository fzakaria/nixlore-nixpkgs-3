From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: patch to honor late terminfo
Date: Sun, 29 May 2016 23:33:43 +0000
Message-ID: <15819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15819
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #15384 at the root instead of setting env vars higher in the hierarchy.
It allos to use fish as a login shell with custom terminals (and TERMINFO).
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@Shados, would you mind reviewing this PR ? It works for me on my remote server. 

This is a port of https://github.com/fish-shell/fish-shell/pull/3071 to the packaged fish version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15819
base-commit: d18ba0f50d63c987b874acd086ecf848cecc5542
