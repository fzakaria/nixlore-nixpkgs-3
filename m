From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: Make build options configurable
Date: Wed, 02 Jan 2019 18:49:09 +0000
Message-ID: <53222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The binary closure for systemd is quite large in the default configuration. This patch provides a simple way to turn off build options that aren't needed by some users, removing the corresponding dependencies. It also makes it easy to turn on additional features that NixOS doesn't enable by default.

Since `doCheck` was disabled, this commit also disables building tests by default. If the caller requests building tests, then `doCheck` will be turned on as well. The tests are probably still just as broken as they were before, but if someone wants to try them, they can build with `features.tests=true`.

###### Things done

The build log from this version is identical to the build log from the previous version, with the following exceptions:

- Store paths vary, of course.
- Configure messages like "Dependency libselinux found: NO" are gone; the corresponding checks are explicitly disabled now.
- Tests aren't built since we don't run them.
- The build phase compiles files in different orders due to parallel build.
- The install and fixup phases touch files in different orders, but they touch all the same files.

The `man` output's closure size is 8 bytes bigger (a less gzip'able store path in a man page somewhere, I guess?) but the other outputs have identical closure sizes.

Also, the same set of paths appear in each output before and after this patch. Their contents differ due to varying store paths so I haven't checked if there are more subtle differences, but based on the above results I suspect they're equivalent.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53222
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
