From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libmicrodns: 0.1.0 -> 0.1.2
Date: Fri, 03 Apr 2020 17:29:18 +0000
Message-ID: <84199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84199
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildsystem switched to Meson+Ninja. Will backport to 20.03 after this PR is merged.

https://github.com/videolabs/libmicrodns/releases/tag/0.1.1
https://github.com/videolabs/libmicrodns/releases/tag/0.1.2

###### Motivation for this change

- [CVE-2020-6071](https://nvd.nist.gov/vuln/detail/CVE-2020-6071)
- [CVE-2020-6072](https://nvd.nist.gov/vuln/detail/CVE-2020-6072)
- [CVE-2020-6073](https://nvd.nist.gov/vuln/detail/CVE-2020-6073)
- [CVE-2020-6077](https://nvd.nist.gov/vuln/detail/CVE-2020-6077)
- [CVE-2020-6078](https://nvd.nist.gov/vuln/detail/CVE-2020-6078)
- [CVE-2020-6079](https://nvd.nist.gov/vuln/detail/CVE-2020-6079)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- obs-ndi

  16 package built:
- elisa
  - libmicrodns
  - libsForQt5.phonon-backend-vlc
  - libsForQt5.vlc
  - megaglest
  - minitube
  - netease-cloud-music
  - obs-linuxbrowser
  - obs-studio
  - obs-wlrobs
  - pympress
  - python27Packages.python-vlc
  - python37Packages.python-vlc
  - python38Packages.python-vlc
  - strawberry
  - tribler

obs-ndi doesn't build because it seems to require manual source download?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84199
base-commit: 9e55da14fee564f9f9730111e579bd257dce4319
