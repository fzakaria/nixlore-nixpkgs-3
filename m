From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imagej: init at 150
Date: Wed, 26 Apr 2017 15:36:41 +0000
Message-ID: <25247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25247
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add ImageJ (an image processing/analysis software).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] `meta.maintainers` is set (by adding an email address to `default.nix`; no entries were added to `lib/maintainers.nix`)

##### Possible improvements

- According to the official documentation, should be able to compile and run
  ImageJ by using JDK version 48 ("JDK 1.4") or later.
- The binary version (packaged here) provided by NIH appears to be compiled
  using the JDK version 49 ("JDK 5"), and thus should work on every platform
  where a JRE of version 49 or later is available.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25247
base-commit: 120f017646e6cf2ad83d2de300c68f3d4c461112
