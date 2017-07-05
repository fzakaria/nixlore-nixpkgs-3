From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Wed, 05 Jul 2017 22:06:08 +0000
Message-ID: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I needed the latest features of gitlab, mostly subgroups introduced in gitlab 9

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

So this PR is huge, mostly because gitlab is a gigantic pain in the ass to package properly for nixos. In gitlab 9 they started using webpack on the front-end, which means nodejs dependency along with the ruby ones ! Fortunately enough, they use yarn, and `yarn2nix` was very simple to adapt to this. I included [buildYarnPackageDeps](https://github.com/NixOS/nixpkgs/compare/master...roblabla:update-gitlab#diff-0c101fc5429e2575d64c90df35442981R10), but it'd be nice if it was included in a canonical place in NixOS. CF https://github.com/NixOS/nixpkgs/issues/20637

They also added (yet another) service, gitaly, that's supposed to be a cache layer on top of git.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27159
base-commit: 74f55017d26bb0931184bbcb54630000ce5ee107
