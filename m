From: "shuhaowu" <shuhaowu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCV compiled with enableGTK3 doesn't show GUI window on Ubuntu
Date: Sat, 28 Mar 2020 16:50:55 +0000
Message-ID: <83608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83608
X-GitHub-Login: shuhaowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
OpenCV4 when compiled with `enableGTK3` doesn't show GUI window using `cv2.namedWindow` on Ubuntu 18.04 and 16.04.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Nix on Ubuntu
2. Install   `python37Packages.opencv4.override { enableGtk2 = enableGtk2; }` and `python37`
3. In nix-shell, type `python` and then `import cv2; cv2.namdWindow("foo")`. Observe that no GUI show up.

**Expected behavior**
A GUI window should show up.

**Metadata**

```
  /nix/store/8pkkw458w4q00gp9yrcg95mxc72nzd85-nix-info
copying path '/nix/store/8pkkw458w4q00gp9yrcg95mxc72nzd85-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-76-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixpkgs-20.09pre217526.9b3515eb95d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

The above is 16.04 but the same failure is observed on 18.04.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83608
