From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Spidermonkey cleanup
Date: Thu, 13 Dec 2018 14:02:22 +0000
Message-ID: <51942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51942
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We keep a lot of spidermonkey versions, one which wasn't used at all. The default version was also very old and was only used three places:
  - jsawk
  - plowshare
  - pyload

~I changed the default to ~60~ 38 which didn't break the build of the above packages, though I didn't tested them in any serious fashion~

Changed default to 38 as some dependencies require a `js` binary which 52 and 60 doesn't ship with (could link, but eg. fedora and arch doesn't at least).

###### Things done

Of note:
- changed default to 38
- removed 17 and then unused 31
- upgraded 60.3.0 to 60.4.0 and did some cleanup
  In particular I turned on `--enable-optimize` this made the build a bit slower, but should hopefully be worth i (it turns on `-O3`). Eg. fedora disabled it a long time ago due to a gcc bug which is no longer with us. I ran up a VM with gnome and tested `gnome-maps` which uses gjs without problems
- upraded 38.2.1.rc0 to last released 38.8.0, changed from random to url to official mozilla url.

Did a nix-review:

  34 package were build:
- adapta-gtk-theme
  - arc-theme
  - buildah
  - chrome-gnome-shell
  - flatpak
  - flatpak-builder
  - gnome-builder
  - gnome3.anjuta
  - gnome3.gjs
  - gnome3.gnome-characters
  - gnome3.gnome-documents
  - gnome3.gnome-flashback
  - gnome3.gnome-maps
  - gnome3.gnome-session
  - gnome3.gnome-shell
  - gnome3.gnome-shell-extensions
  - gnome3.gnome-software
  - gnome3.gnome-sound-recorder
  - gnome3.gnome-terminal
  - gnome3.gnome-tweak-tool
  - gnome3.gnome-weather
  - gnome3.gpaste
  - gnome3.polari
  - gnome3.pomodoro
  - gnome3.sushi
  - gtkpod
  - jsawk
  - minishift
  - ostree
  - plowshare
  - pyload
  - rpm-ostree
  - skopeo
  - spidermonkey

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51942
base-commit: c301779be3ea179aa89767240f3eb06d657d873e
