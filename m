From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.bleach build broken
Date: Fri, 20 Dec 2019 11:06:07 +0000
Message-ID: <76093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76093
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
2012dd5734ef0f15a68794020283b112625b3f95 broke the build of python38Packages.bleach, see [here](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python38Packages.bleach.x86_64-linux), python37 is still [fine](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python37Packages.bleach.x86_64-linux).
This is probably an upstream issue in either bleach or python.
bleach [master](https://github.com/mozilla/bleach/commit/27bac8e7c00f8a15dc2a80f19e592e2fe98bbc93) still has this behavior, though.
They do [test on 3.8](https://github.com/mozilla/bleach/pull/490), that is however 3.8.0, not 3.8.1 as of writing this.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python38Packages.bleach
# a list of nixos modules affected by the problem
module:
```

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76093
