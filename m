From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] chromium: 78.0.3904.108 -> 79.0.3945.79
Date: Wed, 11 Dec 2019 16:03:04 +0000
Message-ID: <75516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75516
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://chromereleases.googleblog.com/2019/12/stable-channel-update-for-desktop.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested `chromium` on x86_64 NixOS master:
w/ NVIDIA: WebGL, YouTube, audio output, Twitter, Octane 2.0, wasm Google Earth, Widevine OK
w/ radeon: WebGL, YouTube, audio output, Widevine OK

Tested `chromiumDev` on x86_64 NixOS master:
w/ radeon: WebGL, YouTube, audio output OK

###### Notify maintainers

cc @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75516
base-commit: 18571d6f0a11b8c3fcab3f86812499e44575d84a
