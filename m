From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: 79.0.3945.117 -> 79.0.3945.130
Date: Sun, 26 Jan 2020 23:03:11 +0000
Message-ID: <78584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78584
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2020/01/stable-channel-update-for-desktop_16.html

This update includes 11 security fixes.

CVEs: CVE-2020-6378 CVE-2020-6379 CVE-2020-6380 CVE-2020-0601

###### State

Trying to build and test `chromium` on `x86_64` until we have a new maintainer (https://github.com/NixOS/nixpkgs/issues/78450). I can test `google-chrome` as well but I cannot test this on AArch64 (and I will most likely not have the time to build Chromium on the `beta` and `dev` channels as well).

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromium | :heavy_check_mark:  | @primeos |
| x86_64 | nixosTests.chromium | :heavy_check_mark:  | @primeos |
| x86_64 | google-chrome | :heavy_check_mark:  | @primeos |
| aarch64 | chromium | ✔️ | @thefloweringash |

Tested: Browser startup + version matches, Random Browsing, Video+Audio (YouTube), and [WebGL](https://get.webgl.org/).

Additional/optional tests:

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromiumBeta | builds  | @primeos |
| x86_64 | google-chrome-beta | :heavy_check_mark:  | @primeos |
| x86_64 | google-chrome-dev | :heavy_check_mark:  | @primeos |
| aarch64 | chromiumBeta | ✔️ | @thefloweringash |
| aarch64 | chromiumDev | ✔️ | @thefloweringash |

cc @bendlas @thefloweringash (sorry, forgot this initially :o)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78584
base-commit: a7ffeaae61806dbff5f54633b9cc810dbf2ef923
