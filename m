From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] texlive: rename the directory texlive-new -> texlive
Date: Tue, 21 Jun 2016 10:24:57 +0000
Message-ID: <16391.patch.2217b328f993@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391/commits/2217b328f993bf0a484d90fd4b8aaff06a318bf4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1509.xml    |     2 +-
 .../tools/typesetting/tex/texlive-new/bin.nix |   292 -
 .../typesetting/tex/texlive-new/combine.nix   |   234 -
 .../typesetting/tex/texlive-new/default.nix   |   186 -
 .../typesetting/tex/texlive-new/fixHashes.sh  |    10 -
 .../tex/texlive-new/fixedHashes.nix           |  7059 -----
 .../typesetting/tex/texlive-new/pkgs.nix      | 25169 ----------------
 .../typesetting/tex/texlive-new/setup-hook.sh |     7 -
 .../typesetting/tex/texlive-new/texlinks.diff |     9 -
 .../tex/texlive-new/texlinks.patch            |    15 -
 .../typesetting/tex/texlive-new/tl2nix.sed    |    31 -
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   292 +
 .../tools/typesetting/tex/texlive/combine.nix |   234 +
 .../tools/typesetting/tex/texlive/default.nix |   186 +
 .../typesetting/tex/texlive/fixHashes.sh      |    10 +
 .../typesetting/tex/texlive/fixedHashes.nix   |  7059 +++++
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 25169 ++++++++++++++++
 .../typesetting/tex/texlive/setup-hook.sh     |     7 +
 .../typesetting/tex/texlive/texlinks.diff     |     9 +
 .../typesetting/tex/texlive/texlinks.patch    |    15 +
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    31 +
 pkgs/top-level/all-packages.nix               |     4 +-
 22 files changed, 33015 insertions(+), 33015 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/bin.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/combine.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/default.nix
 delete mode 100755 pkgs/tools/typesetting/tex/texlive-new/fixHashes.sh
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/texlinks.diff
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/texlinks.patch
 delete mode 100644 pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed
 create mode 100644 pkgs/tools/typesetting/tex/texlive/bin.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/combine.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/default.nix
 create mode 100755 pkgs/tools/typesetting/tex/texlive/fixHashes.sh
 create mode 100644 pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/pkgs.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/setup-hook.sh
 create mode 100644 pkgs/tools/typesetting/tex/texlive/texlinks.diff
 create mode 100644 pkgs/tools/typesetting/tex/texlive/texlinks.patch
 create mode 100644 pkgs/tools/typesetting/tex/texlive/tl2nix.sed

[nixlore: this patch is 1916446 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-1509.xml b/nixos/doc/manual/release-notes/rl-1509.xml
diff --git a/pkgs/tools/typesetting/tex/texlive-new/bin.nix b/pkgs/tools/typesetting/tex/texlive-new/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/combine.nix b/pkgs/tools/typesetting/tex/texlive-new/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/default.nix b/pkgs/tools/typesetting/tex/texlive-new/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/fixHashes.sh b/pkgs/tools/typesetting/tex/texlive-new/fixHashes.sh
diff --git a/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh b/pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh
diff --git a/pkgs/tools/typesetting/tex/texlive-new/texlinks.diff b/pkgs/tools/typesetting/tex/texlive-new/texlinks.diff
diff --git a/pkgs/tools/typesetting/tex/texlive-new/texlinks.patch b/pkgs/tools/typesetting/tex/texlive-new/texlinks.patch
diff --git a/pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixHashes.sh b/pkgs/tools/typesetting/tex/texlive/fixHashes.sh
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/setup-hook.sh b/pkgs/tools/typesetting/tex/texlive/setup-hook.sh
diff --git a/pkgs/tools/typesetting/tex/texlive/texlinks.diff b/pkgs/tools/typesetting/tex/texlive/texlinks.diff
diff --git a/pkgs/tools/typesetting/tex/texlive/texlinks.patch b/pkgs/tools/typesetting/tex/texlive/texlinks.patch
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2217b328f993bf0a484d90fd4b8aaff06a318bf4.patch
