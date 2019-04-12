From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Fri, 12 Apr 2019 10:56:01 +0000
Message-ID: <59347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates Rapid Photo Downloader to 0.9.14 and fixes #56815

###### Motivation for this change

- Version bump
- Actually make it work:
    - Does not require `exiftool` to be present in the user environment
    - Can now successfully find `libmediainfo`
    - Can now successfully generate video thumbnails

Known issues:

- Support for RAW images is not fully functional.

    [Rapid Photo Downloader](https://www.damonlynch.net/rapid/) uses [Rawkit](https://rawkit.readthedocs.io/en/latest/) bindings to [libraw](https://www.libraw.org/).

    Rawkit is unmaintained, and its most recent release does not support libraw 0.19. The nixpkgs collection has included 0.19 since [mid-2018](https://github.com/NixOS/nixpkgs/commit/92d48c6a21a0fe1c814d611b8a923688404f83f0#diff-0d9f1728501ca545bce47c7ed02e1214).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59347
base-commit: 4907b2165b225213cbf380333f522a6e6bc7a14d
