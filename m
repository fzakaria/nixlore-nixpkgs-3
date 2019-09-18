From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chromium: 77.0.3865.75 -> 77.0.3865.90
Date: Wed, 18 Sep 2019 22:22:55 +0000
Message-ID: <69054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69054
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://chromereleases.googleblog.com/2019/09/stable-channel-update-for-desktop_18.html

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested chromium: WebGL, YouTube, WideVine, audio output OK; tested with and without `enableWideVine`.

Tested chromiumBeta: appears to start, no further testing because it's identical to chromium

Tested chromiumDev: WebGL, YouTube, WideVine, audio output OK; though YouTube appears to have performance issues when scrolling

###### Notify maintainers

cc @bendlas
testers/committers @samueldr @andir

Please also cherry-pick to release-19.09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69054
base-commit: 9d09cf0fc3441bdfb3f8b640b6c7139889f78ddd
