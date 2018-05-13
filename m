From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libressl: init at 2.7, change url to https
Date: Sun, 13 May 2018 13:51:36 +0000
Message-ID: <40440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40440
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[LibreSSL 2.7 has been released in March](https://www.libressl.org/releases.html). Since 2.6.4, a memory leak, null check, and `tls_config_clear_keys()` bug have been fixed, apart from other improvements.

The releases page states:

> LibreSSL transitions to a new stable release branch every 6 months in coordination with the OpenBSD development schedule. LibreSSL stable branches are updated for 1 year after their corresponding OpenBSD branch is tagged for release.

If I understand correctly, this means that 2.5 is no longer supported, as 2.5.3 was tagged for OpenBSD 6.1 on April 11th, 2017, and OpenBSD 6.2 included LibreSSL 2.6.3. However, previous release notes of 2.6.3 and 2.5.3 also include “LibreSSL 2.4.x support has also ended” and “LibreSSL 2.3.x support has also ended”. The release notes of 2.7.2 (that goes with OpenBSD 6.3) did not include such a statement. I am not sure whether this is intentional, or an oversight in the release notes. In any case, it would probably be a good idea to update the default `libressl` to a newer version in the future.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The contributing guidelines say to also update the `license` field, but the situation for LibreSSL is complicated, I am not really sure what to put there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40440
base-commit: 91e9f1d737bc2d4942cc78f063b167e16fae4b47
