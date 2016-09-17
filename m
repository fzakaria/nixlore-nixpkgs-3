From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pump.io: git-2015-11-09 -> 1.0.0
Date: Sat, 17 Sep 2016 12:32:45 +0000
Message-ID: <18697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18697
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New upstream release with some security fixes. Release notes: https://github.com/e14n/pump.io/releases/tag/v1.0.0

Updated nix generation to use the new node2nix, so I ask @svanderburg to please have a look.

Please note: this won't solve the release tests failing on i686-linux. For that, #18574 and #18622 need to be merged. As I understand it, without these PRs (at least the first one), it's impossible to configure mongodb to work on i686.

If this PR is merged, then #18615 can be closed.

Cheers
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18697
base-commit: 32352638ece25645b15bb613e9fa4142ad46b9f1
