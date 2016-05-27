From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Update and fix beancount
Date: Fri, 27 May 2016 13:08:08 +0000
Message-ID: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update: `beancount`. Beancount doesn't have releases, so I updated to a newer hash.

This changeset introduces more packages as they are new dependencies of beancount or not-yet updated dependencies of it.

I run into issues as `pythonPackages.google` does not provide `google.appengine`. Can someone help me investigate?

I also added `uritemplate` which seems to be `uritemplate_py` renamed and in a new version. Maybe @pSub could help investigate what to do here. Update `uritemplate_py` or add a new package for the renamed project?
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15753
base-commit: aa4e1093c5c0ceb2a69b8b565d9fd51c2b791136
