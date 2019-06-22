From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Sat, 22 Jun 2019 03:31:23 +0000
Message-ID: <63643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* **Fix cairo build on macOS** by disabling Xlib support.
* **Fix ffmpeg-full build on macOS** by making sure that the `nvenc` option is not used.
* **Fix handbrake build** by adding a dependency on lzma (for all platforms) and adding some Darwin-specific libraries and patches.
* **Fix mp4v2 build** by building against the C++03 standard. The package has some code that is not valid under the newer standards.
* **Add [video-transcoding](https://github.com/donmelton/video_transcoding),** a set of scripts for transcoding, inspecting, and converting videos.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @codyopel @fuuzetsu @Anton-Latukha @wmertens

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63643
base-commit: 663542ad0483131e8c36742283191a8f40a7363d
