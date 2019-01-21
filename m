From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gstreamer-1.16.0
Date: Mon, 21 Jan 2019 01:59:05 +0000
Message-ID: <54398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [x] Based upon the (tiny) #54380; let's merge that first. (**done**)
* [x] Wait for 1.16 to be released (https://github.com/NixOS/nixpkgs/pull/54398#issuecomment-455932989)
* [x] Fix any fallout when 1.16 is released

## Motivation for this change

~The latest gstreamer version~ The current gstreamer development version, leading up to the next to-be-released 1.16 stable version. Already doing some work here so we have less work to do when 1.16 comes out.

**Edit:** This is now, and the PR has been updated.

Copying an important part of the commit message:

---

During the 1.14 -> 1.15 upgrade, lots of stuff stopped working because gstreamer changed what features are enabled by default and which ones are automatically turned on/off via pkgconfig dependency detection.

This resulted in the `gstreamer` ("core" attribute in nixpkgs) package to have only 15 of its previous 163 build targets enabled, and downstream packages breaking correspondingly.

To ease maintainability and to ensure users will find the expected features available (and when not, will see in the nix file why not), we now pass the `-Dauto_features=enabled` Meson build flag to all gstreamer builds, which sets all `auto` dependencies to `enabled`, and we explicitly disable those that we can't build .

This means in particular that `gst-plugins-bad` now has vastly more integrations (namely all for which nixpkgs has libraries available).

## @nh2's notes while working on this (for posterity)

* various meson patches: Removed: Seem no longer necessary, but I haven't checked all the details and whether the patches were fully merged or only partially.
  See e.g. https://lists.freedesktop.org/archives/gstreamer-bugs/2018-August/223857.html where they say
  > Committed without the gl part which was installed into libdir on purpose. You will have to take account of that in your packaging.
* libice: `gstreamer-check-1.0.pc` not found (and indeed it's not there)
  * fixed by `-Dcheck=enabled` meson flag, see https://github.com/GStreamer/gstreamer/blob/6ea4380230d1cca1d63196dfbd753af887b8b241/pkgconfig/meson.build#L32
* `core` configure output:
  ```diff
  -Found pkg-config: /nix/store/4iij6zf2z7gx68rx3kg28xi5rqvnfja6-pkg-config-0.29.2/bin/pkg-config (0.29.2)
  -Dependency libunwind found: YES 1.3.1
  -Found CMake: NO
  -Dependency libdw found: NO (tried pkgconfig and cmake)
  -Message: Support for backtraces is partial only.
  +Dependency libunwind skipped: feature libunwind disabled
  +Dependency libdw skipped: feature libdw disabled
  +Checking for function "backtrace" : YES
  ```
  * likely the same as before (partial support), but I improved it by adding an `elfutils` dep which provides `libdw`
* `core` configure output:
  -Build targets in project: 163
  +Build targets in project: 15
* `gst-validate` build complains that `GstPbutils-1.0.gir` couldn't be found / `GEN`'d even though it says `checking for GST_PBUTILS... yes` before
  * probably due to `core` configure output: `Program g-ir-scanner skipped: feature introspection disabled`

## Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested via:

`NIX_PATH=nixpkgs=. nix-shell -p gst_all_1.gstreamer -p gst_all_1.gst-plugins-good -p gst_all_1.gst-plugins-base -p gst_all_1.gst-plugins-bad -p gst_all_1.gst-plugins-ugly -p gst_all_1.gst-libav -p gst_all_1.gst-rtsp-server -p gst_all_1.gst-validate -p gst_all_1.gst-vaapi`

CC @matthewbauer

## TODO

* [x] Merge #54380
* [x] Somebody should double-check whether indeed all patches removed in this PR have all their contents merged upstream, or if some were merged only partially
  * Done in https://github.com/NixOS/nixpkgs/pull/54398#issuecomment-455939823
* [x] Check that the vastly-increased `gst-plugins-bad` integrations work on Darwin, make those conditional that don't
  * See #60922
* [ ] This needs some real testing from some real NixOS users, as I haven't checked whether any of the multimedia functionality actually works (I only built it)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54398
base-commit: 32a992af8bd3f838114427d3ec0b3035193d88c7
