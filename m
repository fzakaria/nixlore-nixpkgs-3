From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Wed, 25 Apr 2018 23:22:23 +0000
Message-ID: <39512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- [x] Switched from `fetchFromGitHub` to `fetchurl` due to upstream change of storage and usage of metadata of versions.
  Instead of just version, current `version.txt` now stores:
  ```
  URL=https://github.com/HandBrake/HandBrake.git
  HASH=b463d33a4ed4c9da5fb6432e7fb7e08422fc1aad
  SHORTHASH=b463d33a4
  TAG=1.1.0
  TAG_HASH=b463d33a4ed4c9da5fb6432e7fb7e08422fc1aad
  REV=0
  BRANCH=
  REMOTE=https://github.com/HandBrake/HandBrake.git
  DATE=2018-04-05 19:31:47 +0200
  ```
  This info is available in a tarball from site.
  GitHub tarball does not have this file. And upstream leaves to package managers to populate this information. So during discussion I and upstream saw getting tarball from official site (`fetchurl`) as a more convenient way for now.
- [x] HandBrake upstream has a [LibAV patch](https://github.com/HandBrake/HandBrake/blob/master/contrib/ffmpeg/A21-mp4-sdtp.patch) that adds sdtp (sample dependency) into `movenc`. Compilation of `1.1.0` relies on this patch.
- [x] Removed `substituteInPlace make/configure.py` since it is no longer needed, now date information seems to be taken from `version.txt`
- [x] Updated HandBrake to `1.1.0`

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39512
base-commit: bae15c811f182132c77f3c20b6785c9297e8498f
