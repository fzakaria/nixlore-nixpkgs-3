From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.spyder broken
Date: Fri, 14 Feb 2020 02:52:23 +0000
Message-ID: <80083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80083
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Spyder won't build from master (c1741fc12a3329cf4c4509f22c60dfd4d54a192f).

**To Reproduce**
```
nixpkgs> nix-build -A python3Packages.spyder
<snipped>
installing
Executing pipInstallPhase
/build/spyder-4.0.0/dist /build/spyder-4.0.0
Processing ./spyder-4.0.0-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement intervaltree (from spyder==4.0.0) (from versions: none)
ERROR: No matching distribution found for intervaltree (from spyder==4.0.0)
builder for '/nix/store/sbrpfrncamjnhn8bvnx6ryw0b9xx490l-python3.7-spyder-4.0.0.drv' failed with exit code 1
error: build of '/nix/store/sbrpfrncamjnhn8bvnx6ryw0b9xx490l-python3.7-spyder-4.0.0.drv' failed
```
**Additional context**
A batch update of python packages bumped spyder from 3.3.6 to 4.0.0, but didn't add the new dependencies such as `intervaltree`.
https://github.com/NixOS/nixpkgs/blob/c1741fc12a3329cf4c4509f22c60dfd4d54a192f/pkgs/development/python-modules/spyder/default.nix

I'm confused why this version bump was done. Unless I'm missing something huge, I think this derivation would never have successfully built.

I think I can fix this all myself, I'll open up a draft PR as I work on it.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python3Packages.spyder
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80083
