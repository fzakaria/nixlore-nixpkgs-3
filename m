From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash-4.3: Patch 42 changed its hash
Date: Sun, 06 Dec 2015 19:24:10 +0000
Message-ID: <11512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11512
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building bash failed with the following error message:

```
trying http://ftpmirror.gnu.org/bash/bash-4.3-patches/bash43-042
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   332  100   332    0     0   1889      0 --:--:-- --:--:-- --:--:--  1908
100  1535  100  1535    0     0   7789      0 --:--:-- --:--:-- --:--:--  7789
output path ‘/nix/store/pdwz581jbf27cm2lvmngrhnrbyd5bv7a-bash43-042’ should have sha256 hash ‘1bwhssay66n75fy0pxcrwbm032s6fvfg7dblzbrzzn5k38a56nmp’, instead has ‘06a90k0p6bqc4wk2dsmapna69124an76xvlnlj3xm497vci968dc’
cannot build derivation ‘/nix/store/nkn2j7v1ws8yq17b4kdkxyqd2dbdwjcg-bash-4.3-p42.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nkn2j7v1ws8yq17b4kdkxyqd2dbdwjcg-bash-4.3-p42.drv’ failed
```

I ran `update-patch-set.sh` and noticed that it produced a different hash for patch 42. This PR reflects that change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11512
base-commit: 21332223ec2d0be74deb53edb640dd3d6e424f52
