From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add Telegram Desktop
Date: Mon, 28 Mar 2016 13:58:42 +0000
Message-ID: <14266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14266
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Adds Telegram Desktop and required packages.

P.S.: In my personal rating of packages with completely crazy, "because f*ck you that's why" build sequences this would make a top, and for a long time I feel. The most funny thing is that, modulo several improvements for using more system libraries and more `INCLUDEPATH`s than expected (Because why use pkg-config? Let's just hardcode FHS paths for all packages we use and their dependencies by hand!), this is _an official building procedure_ (see [1](https://github.com/telegramdesktop/tdesktop/blob/master/doc/building-qmake.md)). _Yes_, with a statically built Qt with custom patches "because our font rendering engine uses internal Qt calls". _Yes_, with sed-patches and manual adding of `LIBS` to link to. _Yes_, with this `grep ... | sed ... | xargs make` -- because why spend time to figure out how to properly list dependencies in QMake? And even -- _yes_, with Arch AUR package as an official source for .desktop files.

Not a nice package, certainly. If you spot any profanity in the code, please excuse me -- I was forced.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14266
base-commit: 3d1523ebe2b7433cfc4a9d3c5f0552647285403b
