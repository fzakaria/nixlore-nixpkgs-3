From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] opencv: rename and default to opencv4
Date: Mon, 04 May 2020 17:45:06 +0000
Message-ID: <86808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86808
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make opencv4 the default and make sure all packages that depend on it built with it. The general goal is to reduce closure size for users of packages which can use the latest opencv. See https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026/2

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (used ofborg)
  - [x] faust2jack-unstable (uses `opencv2` explicitly now)
  - [x] faust2jaqt-unstable (uses `opencv2` explicitly now)
  - [x] Tambura (a dependency of fast2jaqt which hasn't really changed it's inputs)
  - [x] ffmpeg-full
  - [x] frei0r-plugins
  - [x] handbrake
  - [x] hydron-unstable
  - [x] kdenlive
  - [x] liquidsoap-full
  - [x] manim
  - [x] mathematica (uses `opencv2` explicitly now (I can't test it since it's unfree))
  - [x] meguca-unstable (already broken)
  - [x] mlt
  - [x] olive-editor
  - [x] libsForQt5.openbr (already broken)
  - [x] openmvs-unstable (already broken)
  - [x] p2pvc (uses `opencv2` explicitly now)
  - [x] pfstools (uses `opencv2` explicitly now)
  - [x] printrun
  - [x] python2.7-gym
  - [x] python2.7-pydub
  - [x] python2.7-pyglet
  - [x] python2.7-pytmx
  - [x] python2.7-remotecv (already broken)
  - [x] python3.7-baselines
  - [x] python3.7-gym
  - [x] python3.7-moderngl_window
  - [x] python3.7-pydub
  - [x] python3.7-pyglet
  - [x] python3.7-pytmx
  - [x] python3.7-rl-coach (already fails to build on [hydra as well](https://hydra.nixos.org/build/118101610/log/tail))
  - [x] python3.7-roboschool
  - [x] python3.8-gym
  - [x] python3.8-moderngl_window
  - [x] python3.8-pydub
  - [x] python3.8-pyglet
  - [x] python3.8-pytmx
  - [x] python3.8-roboschool
  - [x] retroshare (broken anyway)
  - [x] saga (uses `opencv2` explicitly now)
  - [x] seeks (broken anyway)
  - [x] shotcut
  - [x] soundkonverter
  - [x] synfigstudio (already broken)
  - [x] yafaray-core
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86808
base-commit: d3dc37ac775a8853d345ef5b42604b28c63bc3d2
