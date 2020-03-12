From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] airwave: fix VST SDK and Qt plugins
Date: Thu, 12 Mar 2020 04:40:03 +0000
Message-ID: <82380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82380
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* VST SDK 3.6.8 (`vstsdk368_08_11_2017_build_121.zip`) has fallen off the Internet.
* VST SDK 3.6.14 (`vst-sdk_3.6.14_build-24_2019-11-29.zip`) can be automatically downloaded from Steinberg's servers or from GitHub but does not contain the required VST2 SDK headers.

###### Things done

* Made the package use VST SDK 3.6.6 (`vstsdk366_27_06_2016_build_61`).
* Raised an [issue on the Steinberg VST SDK GitHub](https://github.com/steinbergmedia/vst3sdk/issues/51).
* Also added `qt5.wrapQtAppsHook` into nativeBuildInputs as per #65399 (`qt5.mkDerivation` is not an option because of `multiStdenv.mkDerivation` - but hey, now it builds and runs!)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82380
base-commit: a94a5333a4ba15f421caa124d9f7b371b02b6d08
