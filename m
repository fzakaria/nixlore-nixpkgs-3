From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi lirc support is broken because lirc pkgconfig file can't be found
Date: Fri, 27 Mar 2020 05:46:05 +0000
Message-ID: <83468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83468
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The kodi derivation appears to intend to include lirc support in the build as it includes lirc as a `buildInputs`. However, this support is not in fact present in the resulting binaries. Build logs for the derivation indicate that CMake failed to find the liblirc_client library. Investigating this with `nix-shell '<nixpkgs>' -A kodiPlain`, I found that `pkg-config` did not know about `lirc`, most likely because it appears `PKG_CONFIG_PATH` does not include the lirc derivation `lib\pkgconfig` directory despite including the pkgconfig directories for many of the other library dependencies of kodi.

**To Reproduce**
Steps to reproduce the behavior:
1. Enter the kodi build environment with `nix-shell '<nixpkgs>' -A kodiPlain`
2. Verify that `pkg-config --list-all | grep lirc` does not produce any results
3. Verify that `echo $PKG_CONFIG_PATH | grep lirc` does not produce any results
4. Do `unpackPhase && cd source && cmakeConfigurePhase` and see the line `-- LIRCCLIENT enabled: No`.

**Expected behavior**
During the build CMake would report that `LIRCCLIENT` was found and the kodi binary produced would contain that support.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.113, NixOS, 19.09.2318.ae48415e8b5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(amidon): `""`
 - channels(root): `"nixos-19.09.2318.ae48415e8b5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kodiPlain, kodi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83468
