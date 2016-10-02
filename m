From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sun, 02 Oct 2016 16:55:05 +0000
Message-ID: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We have several issues (https://github.com/NixOS/nixpkgs/issues/17876, https://github.com/NixOS/nixpkgs/issues/12472) which arise because Java is not linked to all supported libraries. I propose to add requested and several other libraries to Java's closure, and instead make `minimal` minimal-er. The idea is that `jre8_headless` doesn't support sound, printing and GUI and is used for console and server applications. `jre8`, on the other hand, supports all kinds of GUI-related activities, and is also linked to GTK, CUPS and several GNOME libraries. This makes it much nicer to work with, especially on HighDPI displays -- GTK-2 Java backend is the only one which is DPI-aware.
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19167
base-commit: 9d01cf66a413253e600879ee6fcd638e130c84bd
