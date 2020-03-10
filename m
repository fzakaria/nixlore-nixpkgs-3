From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU radio 3.8 update meta issue
Date: Tue, 10 Mar 2020 17:08:32 +0000
Message-ID: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnuradio 3.8 was released quiet some time ago. There are many changes needed to add it to NixOS at the best possible manner. This issue will be the place to discuss all the details with the maintainers of every Gnuradio related package. Some efforts have been made already in https://github.com/NixOS/nixpkgs/pull/47707 (cc @tomberek) but I hope work done from this issue will supersede it.

I have already thought about most of the details but I reached the conclusion these are too many changes to put in 1 PR. Hence this issue. Here are the main topics I'd like to address:

# Incompatibilities between 3.7 and 3.8

There are 2 types of packages that depend on Gnuradio. Some of which are GUI, end user like programs such as [gqrx](https://gqrx.dk/) and some of which are Gnuradio extra components such as [gr-gsm](https://github.com/ptrkrysik/gr-gsm). Following are the results of my findings in regard to incompatibilities:

## End user packages

click to expand
### [qradiolink](https://github.com/qradiolink/qradiolink)

Maintainers: @markuskowa

#### Info

Doesn't support Gnuradio 3.8 though there's a patch open for that which seem to be working: https://github.com/qradiolink/qradiolink/pull/65

#### Version status

Needs update 0.5.0 -> 0.8.2-3 , link: https://github.com/qradiolink/qradiolink/releases

### [gnss-sdr](https://gnss-sdr.org/)

Maintainers: (None)

#### Version status

Updated.

#### Info

Supports both 3.8 and 3.7. Ref: https://github.com/gnss-sdr/gnss-sdr/search?q=3.8&type=Commits

### [gqrx](https://gqrx.dk/)

Maintainers: @bjornfor @the-kenny @fpletz

#### Version status

Updated.

#### Info

Supports both 3.8 and 3.7. Ref: https://github.com/csete/gqrx/pull/705

### [inspectrum](https://github.com/miek/inspectrum)

Maintainers: @mog

#### Info

Doesn't seem to support both or only 3.8 as there are no open issue nor commits referencing 3.8 api changes. Refs:

- https://github.com/miek/inspectrum/issues?q=is%3Aissue+is%3Aopen+3.8
- https://github.com/miek/inspectrum/search?q=3.8&type=Commits

#### Version status

Needs update: unstable-2017-05-31 -> 0.2.2, link: https://github.com/miek/inspectrum/releases

## Components / Libraries type packages

click to expand
### [gr-nacl](https://github.com/stwunsch/gr-nacl)

Maintainers: @mog

#### Version status

Hasn't been updated since 2017-04-10. I'm most certain it won't be compatible with 3.8.

### [gr-limesdr](https://github.com/myriadrf/gr-limesdr)

Maintainers: @markuskowa

#### Version status

Needs update: 2.0.0 -> 3.0.1, link: https://github.com/myriadrf/gr-limesdr/releases

#### Info

Current version supports only 3.7, next version supports only 3.8.

### [gr-osmosdr](https://github.com/osmocom/gr-osmosdr)

Maintainers: @the-kenny @bjornfor

#### Version status

Needs update: 0.1.5 -> 0.2.0, link: https://github.com/osmocom/gr-osmosdr/releases

#### Info

Current version supports only 3.7, next version supports only 3.8.

### [gr-rds](https://github.com/bastibl/gr-rds)

Maintainers: @mog

#### Version status

Needs update: 1.1.0 -> 3.8.0, link: https://github.com/bastibl/gr-rds/releases

#### Info

Current version supports only 3.7, next version supports only 3.8.

### [gr-ais](https://github.com/bistromath/gr-ais)

Maintainers: @mog

#### Version status

Hasn't been updated since 2015-12-20. I'm most certain it won't be compatible with 3.8.

### [gr-gsm](https://github.com/ptrkrysik/gr-gsm)

Maintainers: @mog

#### Version status

Needs update: 2016-08-25 -> 0.42.2, link: https://github.com/ptrkrysik/gr-gsm/releases

#### Info

When testing the update with Gnuradio 3.7, it seemed to pass the configurePhase but the build failed with:

click to expand
```
Warning: Can't parse color code "#000" for domain "gr_message"
Warning: Can't parse color code "#000" for domain "gr_message"
Warning: Can't parse color code "#000" for domain "gr_stream"
Warning: Can't parse color code "#000" for domain "gr_stream"
Block key "rtlsdr_source" not found
Block key "rtlsdr_source" not found
Validation failed:

Block - blocks_head_0 - Head(blocks_head):
        Sink - in(0):
                Port is not connected.

Block - gsm_receiver_0 - GSM Receiver(gsm_receiver):
        Param - Cell allocation(cell_allocation):
                Value "[arfcn.downlink2arfcn(fc)]" cannot be evaluated:
                name 'arfcn' is not defined

Block - import_1 - Import(import):
        Param - Import(import):
                Import "from grgsm import arfcn" failed.
Error during file compilation.
make[2]: *** [apps/CMakeFiles/pygen_apps.dir/build.make:90: apps/grgsm_livemon_headless] Error 1
make[2]: *** Waiting for unfinished jobs....
Validation failed:

Block - blocks_rotator_cc_0 - Rotator(blocks_rotator_cc):
        Sink - in(0):
                Port is not connected.

Block - gsm_receiver_0 - GSM Receiver(gsm_receiver):
        Param - Cell allocation(cell_allocation):
                Value "[arfcn.downlink2arfcn(fc)]" cannot be evaluated:
                name 'arfcn' is not defined

Block - import_1 - Import(import):
        Param - Import(import):
                Import "from grgsm import arfcn" failed.
Error during file compilation.
make[2]: *** [apps/CMakeFiles/pygen_apps.dir/build.make:85: apps/grgsm_livemon] Error 1
make[1]: *** [CMakeFiles/Makefile2:1261: apps/CMakeFiles/pygen_apps.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/1cl0252wg3vrdn113w0h8ndqkk43qkzi-gr-gsm-0.42.2.drv' failed with exit code 2
error: build of '/nix/store/1cl0252wg3vrdn113w0h8ndqkk43qkzi-gr-gsm-0.42.2.drv' failed

```
Haven't tested with 3.8.

## Gnuradio 3.7 branch

Gnuradio is still maintaining a 3.7 branch and it had a release, see: https://www.gnuradio.org/news/2020-02-16-gnu-radio-v3-7-14-0-release/ . I guess we should update that as well.

# Other Improvements

## Introduce `enable` / `disable` flags

Gnuradio has a lot of features that can be enabled and disabled via Cmake flags. I'd like to make them easily turned on / off declaratively - via `enableThis` and `enableThat` arguments to the derivation. I'm completely open to other ideas as for handling this idea. But I think it can bring great improvement to closure size of packages that use Gnuradio as a library (such as gqrx, qradiolink ..). The idea is that this will enable such packages to use build of Gnuradio that doesn't include the GUI or the companion, which bloat the closure.

### Note

~~[uhd](https://github.com/EttusResearch/uhd) Which is a dependency **of** Gnuradio, has many optional features as well. One of them is `liberio` support, which needs: https://github.com/NixOS/nixpkgs/pull/82259 . After https://github.com/NixOS/nixpkgs/pull/82259 is merged, I'd like to introduce a PR with many new `enable` / `disable` flags for uhd.~~ EDIT: https://github.com/NixOS/nixpkgs/pull/84183 .

## Use a Wrapper Derivation

One of the issues @tomberek encountered when writing https://github.com/NixOS/nixpkgs/pull/47707, was wrapping the executables. This is certainly a complicated issue as some executables need `wrapGAppsHook` and some need qt style wrapping. I can imagine how frustrating that might be since the build can take as long as half an hour and if the wrapping fails, all of the build is lost.

I'd like to address this issue by introducing `gnuradio-unwrapped` and `gnuradio` (wrapped) derivations. Programs that use Gnuradio as a library shouldn't care about the executables being wrapped or not. Hence they'll be able to use `gnuradio-unwrapped` and spare excessive builds.

## Rewrite Plugin System

Along with using wrapper derivations, I'd like to introduce a new plugin system inspired by urxvt's (see https://github.com/NixOS/nixpkgs/pull/77347 ). This way, a user would be able to choose to setup a gnuradio development environment with a selection of `gr-` plugins (declaratively), and the wrapping will be done accordingly. You can read weechat's plugin system for inspiration: https://nixos.org/nixpkgs/manual/#sec-weechat

### Technical details

Currently, these are the files in `pkgs/applications/radio/Gnuradio/`:
```
pkgs/applications/radio/gnuradio
├── ais.nix
├── default.nix
├── gsm.nix
├── limesdr.nix
├── nacl.nix
├── osmosdr.nix
├── rds.nix
└── wrapper.nix
```
I'd like to arrange them like this:
```
pkgs/applications/radio/gnuradio
├── default.nix
├── plugins
│   ├── ais.nix
│   ├── default.nix
│   ├── gsm.nix
│   ├── limesdr.nix
│   ├── nacl.nix
│   ├── osmosdr.nix
│   └── rds.nix
├── unwrapped.nix
└── wrapper.nix
```
While `all-packages.nix` will have something like this:
```
  gnuradio-unwrapped = callPackage ../applications/radio/gnuradio/unwrapped.nix {  };
  gnuradio-plugins = import ../applications/radio/gnuradio/plugins { inherit callPackage; };
  gnuradio = callPackage ../applications/radio/gnuradio/wrapper.nix { };
```
This is roughly the idea. While I guess 3.7 will still be there.

# Unanswered Questions

- Should we drop gr-* packages whose upstraem don't show activity regarding Gnuradio 3.8?
- Related to the above: We'll probably keep Gnuradio 3.7 in the near future. If we'll keep those very old gr-* packages that only work with Gnuradio3.7, how should we handle the plugins / wrapping system of [Gnuradio/wrapper.nix](https://github.com/NixOS/nixpkgs/blob/ef89f7180a190917ec0b0830a22be50b5b4d5942/pkgs/applications/radio/Gnuradio/wrapper.nix#L1-L24)?
- Should we rewrite a plugin system like I proposed for 3.8 but for 3.7? With the old available plugins of today?
- What are the incompatibilities for Nix users we will introduce?
- How to name the new derivations? Should `gnuradio` point to `gnuradio3_7`? or to `gnuradio3_8`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82263
