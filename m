From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] planner: making Gantt and Resource Usage views usable
Date: Fri, 09 Dec 2016 03:23:09 +0000
Message-ID: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gnome Planner couldn't be used to edit the diagrams, now it can.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There was an issue, at least on my (stable) system, with the background in Gantt and Resource Usage views.
Due to apparently a bug with some drawing primitives, the background of the views was totally black -- unusable.
Solved by setting the dashed lines' width to 1 (from 0).
Now at least the grid is shown properly -- diagrams are visible.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21012
base-commit: d295d6860965622d7e565d3edc2f29a234aa527c
