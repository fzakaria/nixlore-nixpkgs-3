From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] imagej: init at 150
Date: Wed, 26 Apr 2017 16:32:35 +0000
Message-ID: <25249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

add ImageJ (a Java based image processing/analysis software).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS (edit: since 5aeab6c)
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

##### Comments

- This is the first time that I am trying to send a pull request to nixpkgs; my apologies in advance for any inconvenience it may cause.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25249
base-commit: de48ca04661117ddd69d563289d146e5097ff7d3
