From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefoxen: remove unused gstreamer dependencies
Date: Wed, 14 Nov 2018 23:33:53 +0000
Message-ID: <50373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50373
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox and, by extension, Tor browser don't support gstreamer any more, this
removes what are effectively unused dependencies.

https://bugzilla.mozilla.org/show_bug.cgi?id=1234092 "Remove gstreamer support"

###### Motivation for this change

Working towards https://github.com/NixOS/nixpkgs/issues/22372 and https://github.com/NixOS/nixpkgs/issues/39975 (removal of old gstreamer and ffmpeg versions).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Built `firefox`, `firefox-esr`, `tor-browser-bundle` and `tor-browser-bundle-bin` and verified media playback works in all (with `mediaSupport` enabled for the tor browsers).

/cc @joachifm @oxij for the tor browser changes

Not sure who, if anyone, to ping for the Firefox changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50373
base-commit: 61d41d7225e070b2be80e6f5fb13083352a42b43
