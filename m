From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVidia 418.74 hashes changed
Date: Sun, 12 May 2019 13:04:14 +0000
Message-ID: <61367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61367
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While trying to update nvidia to 418.74 in 19.03, I got hash errors. It seems like the hashes for `nvidia-settings` and `nvidia-persistenced` have changed.

Old hashes and currently in master:
```
    settingsSha256 = "15mbqdx5wyk7iq13kl2vd99lykpil618izwpi1kfldlabxdxsi9d";
    persistencedSha256 = "0442qbby0r1b6l72wyw0b3iwvln6k20s6dn0zqlpxafnia9bvc8c";
```

New hashes:
```
$ nix-prefetch-url https://download.nvidia.com/XFree86/nvidia-settings/nvidia-settings-418.74.tar.bz2
path is '/nix/store/hbzjcq4viav4l47vz4d20qa2bharycdx-nvidia-settings-418.74.tar.bz2'
01xl5a41qq7iv4d8lf324andy0j96im5rkqzzryp230likfh694n
$ nix-prefetch-url https://download.nvidia.com/XFree86/nvidia-persistenced/nvidia-persistenced-418.74.tar.bz2
path is '/nix/store/dcrbczdw17xh35ass01ma1vmqjjzdcah-nvidia-persistenced-418.74.tar.bz2'
0knl3j43xllv25xgkhvlrbbnqip713yhajjd2kvyvlc2ggq1ap50
```

Does anyone have the old versions available to check what changed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61367
