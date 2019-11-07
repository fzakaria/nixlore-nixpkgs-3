From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libexif: fix CVE-2018-20030
Date: Thu, 07 Nov 2019 01:07:45 +0000
Message-ID: <72958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72958
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Close https://github.com/NixOS/nixpkgs/issues/70104, https://github.com/NixOS/nixpkgs/issues/57153, https://github.com/NixOS/nixpkgs/issues/56361.

###### Things done

Patch for `CVE-2018-20030`. As the fix in https://github.com/libexif/libexif/commit/6aa11df549114ebda520dde4cdaea2f9357b2c89 seems to depend on https://github.com/libexif/libexif/commit/5d28011c40ec86cf52cffad541093d37c263898a, I also pulled that commit in. The fix itself alters `./NEWS` in the source tree and causes a patch failure when directly applied, so I edited that part out and saved it as `./CVE-2018-20030-2.patch`. That is a bit hacky, but the best I could come up with.

Also:

- Use https://github.com/libexif/libexif/commit/c39acd1692023b26290778a02a9232c873f9d71a as source for the old CVE-2017-7544.patch. The resulting patch is identical, but comes in a different format. Therefore we can skip the `patchFlags`.

- Update the website, as http://libexif.sourceforge.net/ shows only a move notice.

- Add erictapen as maintainer.

This needs to be **backported** to `release-19.09`.
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72958
base-commit: 3780b9e69caae0c5e69836e1e823a111b52264d3
