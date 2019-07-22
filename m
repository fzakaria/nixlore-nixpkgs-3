From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Mon, 22 Jul 2019 02:04:11 +0000
Message-ID: <65247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I started out with the goal of adding support for 32-bit ARM to `adoptopenjdk-bin`, but then quickly realized that this binary package could be used to bootstrap the OpenJDK build on these platforms. This led to me also making a lot of changes to clean up the OpenJDK packages.

###### Things done

This PR makes `openjdk8` and `openjdk11` use `adoptopenjdk-bin` for bootstrapping. [AdoptOpenJDK](https://adoptopenjdk.net/) is a well-known organization that provides prebuilt OpenJDK binaries for many architectures. Their build scripts are open source and their infrastructure is publicly visible, which I believe makes Nix's OpenJDK bootstrapping process more transparent and trustworthy than the status quo, which uses a bootstrapping tarball of undocumented origin. From a technical standpoint, AdoptOpenJDK binaries make it easier to bootstrap OpenJDK on more platforms.

While I was working on this, I tried to clean up parts of the packages that I believe are no longer necessary or could be done better, but in doing so I there is the possibility that I broke something. Are there any particularly problematic packages I should test?

###### Testing

|  | `x86_64-linux` | `i686-linux` | `aarch64-linux` | `armv6l-linux` | `armv7l-linux` |
|----------------------|----------------|--------------|-----------------|----------------|----------------|
| `openjdk8` | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: | :no_entry_sign: | :no_entry_sign: |
| `openjdk8_headless` | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: | :no_entry_sign: | :no_entry_sign: |
| `openjdk11` | :heavy_check_mark: | :x:1 | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| `openjdk11_headless` | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| `bazel` | :heavy_check_mark: | | :heavy_check_mark: | | |
| `jmeter` | :heavy_check_mark: | | | | |
| `jetbrains.idea-community`2 | :heavy_check_mark: | | | |
| `javaPackages` | :heavy_check_mark: |

:heavy_check_mark: = builds and runs
:x: = fails to build
:no_entry_sign: = not supported
blank = not tested

1`openjfx11` (and therefore `openjdk11`) fails to build on `i686-linux` for non-obvious reasons, even without this PR, and I did not try to fix it.

2Overridden to use OpenJDK 11 built from source

I do not have the ability to test on macOS, but I did not really touch anything Darwin related.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of binary files (usually in `./result/bin/`) (I didn't test every single binary)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65247
base-commit: f743aa19327cad5b23627f5772566bbc7ed08014
