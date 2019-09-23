From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicated XDG_DATA_DIRS in Qt applications
Date: Mon, 23 Sep 2019 03:37:10 +0000
Message-ID: <69277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69277
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Further to #54525 and relevant to #69272, ```XDG_DATA_DIRS``` is inflated by duplicate store paths:

```sh
$ echo $XDG_DATA_DIRS | sed -e 's/:/\n/g' | grep kwallet | sort
/nix/store/34bl44sm6fyn7qzmj0yl6w4dsxr46718-kwallet-5.61.0-bin/share
/nix/store/34bl44sm6fyn7qzmj0yl6w4dsxr46718-kwallet-5.61.0-bin/share
/nix/store/34bl44sm6fyn7qzmj0yl6w4dsxr46718-kwallet-5.61.0-bin/share
/nix/store/sr02l2rbmkp8mqqbn0v98xxhrdq0lch5-kwallet-5.61.0/share
/nix/store/sr02l2rbmkp8mqqbn0v98xxhrdq0lch5-kwallet-5.61.0/share
/nix/store/sr02l2rbmkp8mqqbn0v98xxhrdq0lch5-kwallet-5.61.0/share
```

Essentially all dependencies are there 3 times.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch konsole
2. Run the command mentioned above

**Expected behavior**
Each store path should only be listed once.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 20.03.git.48ca992ad6bM (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre188608.984851a9bfa"`
 - channels(peter): `"home-manager"`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`


Cc: @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69277
