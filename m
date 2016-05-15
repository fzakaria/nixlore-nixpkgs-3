From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Minetest 0.4.13 -> 0.4.14
Date: Sun, 15 May 2016 19:05:02 +0000
Message-ID: <15481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15481
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

http://dev.minetest.net/Changelog#0.4.13_.E2.86.92_0.4.14

Added ncurses because there's now support for a ncurses interface for server admin.

Added leveldb (but not redis) support because #minetest said I should. Apparently it's faster than the default sqlite3.

maintainers @jgeerds @c0dehero

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15481
base-commit: f40accdb401d3362de9d596113df2fde93644f83
