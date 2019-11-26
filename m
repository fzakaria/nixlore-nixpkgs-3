From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] kicad: cleanup, fix and update
Date: Tue, 26 Nov 2019 12:16:11 +0000
Message-ID: <74259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74259
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixes #72248
fixes #49090

includes / closes #72813
affected by #73145, #39493

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  * +101466360 (whatever units those are...) (comparing old `kicad-with-packages3d` to new `kicad`)
  * +105110176 (old `kicad` vs new `kicad-small`)
  * +5342432736 (old `kicad` vs new `kicad`, now includes the 3D packages)
  * +9955620808 (fixed `kicad-unstable`)
    * of which 3517424376 because `debug = true;`
- [x] Ensured that relevant documentation is up to date
  * i couldn't find any...
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* start from #72813

* separate the building in base.nix
  * separate derivation, reused for kicad-small
  * source switched to gitlab as development has moved there

* separate the libraries' definitions in libraries.nix

* separate derivations, reused for kicad-small
  * i18n isn't a library but here, gets linked into each base derivation
    * currently the only one moved to gitlab

* a bunch of wrapping in default.nix
  * moved all the revs, hashes and dependency specifics here
  * accept a pname to select which package to build [ kicad | kicad-small | kicad-unstable ]
  * pass the library paths as env vars in the wrapper

* make kicad have the 3D packages by default
  * add alias for kicad-with-packages3d
  * and remove that from all-packages.nix

* add kicad-small to preserve the original kicad behaviour of not including the 3D packages (5gb)

* fix kicad-unstable
  * use wxGTK31
    * brings high DPI support?
    * the python shell in pcbnew fails to open...


###### Status

- [ ] perfect default.nix
  - [ ] kicad from nix on debian
    - [ ] the 3D viewer doesn't work, missing the viewport
      - could be because of my old debian machine
      - probably unrelated, but the only remaining output is fontconfig errors
    - [ ] python error `no module named 'math'` goes away in a `nix-shell --pure`, how replicate this behaviour in an installation?
  - [ ] figure out what meta.platforms to set (kicad is cross-platform)
  - [x] aarch64 builds by using opencascade-occt
      - [x] functionality tested on x86_64
      - [x] functionality tested on aarch64
  - [ ] file chooser not getting the icon for *.pro
    - i seem to recall it worked at some point, but can no longer find it
  - [ ] 5.1.x fails 1 test (eeschema)
    - probably not nix's fault, kicad's master branch tests right

  - kicad-small (without 3D models), should it be?

  - unstable
    - [x] needs a way to override version, and rev and sha256 for each of the separated libraries
      - passing in a `pname` and using that to switch the sources and some other stuff

###### nice-to-haves

- [x] separate the built kicad from the wrapping (to make wrapper debugging quicker)
  - i18n can't be fully separated
  - [x] move all the all-packages.nix stuff to the wrapper (default.nix)

###### reminders to self, before undrafting, do:

- switch all sources to gitlab if they've completed the move by then
- [x] summarize the changes
- the fix for #72248 is temporary, check [the upstream MR](https://gitlab.com/kicad/code/kicad/merge_requests/11)
- [x] condense commits, fully history available [here](https://github.com/Evils-Devils/nixpkgs/tree/kicad-unstable-full)
  - [x] add myself to maintainers list

###### Notify maintainers

cc @berce 
and @Kiwi who was added (on their request) as a maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74259
base-commit: 091ddf2650952a5eda3d8e1b8adbf960c8b492b4
