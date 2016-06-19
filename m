From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-platform-tools: 23.0.1 -> 24, etc.
Date: Sun, 19 Jun 2016 03:10:52 +0000
Message-ID: <16324.patch.c643c860353e@nixpkgs.nixlore.dev>
In-Reply-To: <16324@nixpkgs.nixlore.dev>
References: <16324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16324/commits/c643c860353e2607ca95929ad511b26cc8d13ebf
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `adb` is now 64 bit. Linking against 64 bit libraries.
- Added `.lib` or `.out` postfix for 32 bit library packages.
- Some libraries are reside in `lib64` instead of `lib`.
- Other version bumps.
---
 pkgs/development/mobile/androidenv/addon.xml  | 2239 ++++++-----
 pkgs/development/mobile/androidenv/addons.nix |   32 +-
 .../mobile/androidenv/androidsdk.nix          |    8 +-
 .../mobile/androidenv/build-tools.nix         |   12 +-
 .../development/mobile/androidenv/default.nix |   18 +-
 .../mobile/androidenv/generate-addons.xsl     |    2 +-
 .../mobile/androidenv/generate-platforms.xsl  |    2 +-
 .../mobile/androidenv/generate-sysimages.xsl  |    2 +-
 .../mobile/androidenv/platform-tools.nix      |   16 +-
 .../mobile/androidenv/platforms-linux.nix     |  112 +-
 .../mobile/androidenv/platforms-macosx.nix    |  112 +-
 .../mobile/androidenv/repository-11.xml       | 3571 ++++++++---------
 .../mobile/androidenv/support-repository.nix  |    4 +-
 .../development/mobile/androidenv/support.nix |    4 +-
 .../development/mobile/androidenv/sys-img.xml | 1010 ++---
 .../mobile/androidenv/sysimages.nix           |  180 +-
 16 files changed, 3816 insertions(+), 3508 deletions(-)

[nixlore: this patch is 424180 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/androidenv/addon.xml b/pkgs/development/mobile/androidenv/addon.xml
diff --git a/pkgs/development/mobile/androidenv/addons.nix b/pkgs/development/mobile/androidenv/addons.nix
diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
diff --git a/pkgs/development/mobile/androidenv/generate-addons.xsl b/pkgs/development/mobile/androidenv/generate-addons.xsl
diff --git a/pkgs/development/mobile/androidenv/generate-platforms.xsl b/pkgs/development/mobile/androidenv/generate-platforms.xsl
diff --git a/pkgs/development/mobile/androidenv/generate-sysimages.xsl b/pkgs/development/mobile/androidenv/generate-sysimages.xsl
diff --git a/pkgs/development/mobile/androidenv/platform-tools.nix b/pkgs/development/mobile/androidenv/platform-tools.nix
diff --git a/pkgs/development/mobile/androidenv/platforms-linux.nix b/pkgs/development/mobile/androidenv/platforms-linux.nix
diff --git a/pkgs/development/mobile/androidenv/platforms-macosx.nix b/pkgs/development/mobile/androidenv/platforms-macosx.nix
diff --git a/pkgs/development/mobile/androidenv/repository-11.xml b/pkgs/development/mobile/androidenv/repository-11.xml
diff --git a/pkgs/development/mobile/androidenv/support-repository.nix b/pkgs/development/mobile/androidenv/support-repository.nix
diff --git a/pkgs/development/mobile/androidenv/support.nix b/pkgs/development/mobile/androidenv/support.nix
diff --git a/pkgs/development/mobile/androidenv/sys-img.xml b/pkgs/development/mobile/androidenv/sys-img.xml
diff --git a/pkgs/development/mobile/androidenv/sysimages.nix b/pkgs/development/mobile/androidenv/sysimages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c643c860353e2607ca95929ad511b26cc8d13ebf.patch
