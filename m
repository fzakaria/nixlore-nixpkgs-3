From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add FeedReader
Date: Fri, 02 Jun 2017 07:00:02 +0000
Message-ID: <26319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26319
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**NOTE: This is work in progress, not ready yet. I just need some help to finish this.**

FeedReader is a very nice RSS/Atom reader with online synchronization support with ownCloud.

Question: I added Vala support to Gnome Online Accounts. Is this ok? FeedReader requires that.

The `feedreader` package compiles but I get errors when trying to run it:

```
$ nix-shell -p feedreader
$ feedreader
(feedreader:9953): GLib-GIO-ERROR **: Settings schema 'org.gnome.feedreader' is not installed
Trace/breakpoint trap
```

Any ideas how to fix this? I tried adding schema installation to `postInstall` but apparently it doesn't work. I'm using KDE if that matters.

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26319
base-commit: 68faf5d5e5e1583568f9f14a6dbc5dacb3334e7d
