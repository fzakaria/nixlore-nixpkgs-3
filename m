From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ndi: retrieve tarball when users have expressed consent via $NIXPKGS_CONFIG
Date: Sat, 14 Mar 2020 21:57:51 +0000
Message-ID: <82617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82617
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ndi` build should automatically fetch the source tarball from upstream if (and only if) the user has configured some explicit setting in `$NIXPKGS_CONFIG`, confirming that they accept NewTek's EULA:

    $ wget -O InstallNDISDK_v4_Linux.tar.gz http://new.tk/NDISDKLINUX

Other proprietary packages in Nixpkgs are doing the same thing, so it's probably okay. This feels simpler that forcing the user to download that file themselves.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82617
