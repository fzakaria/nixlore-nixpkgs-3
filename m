From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] Trinity on NixOS
Date: Sun, 18 Sep 2016 02:15:29 +0000
Message-ID: <18715.patch.8041d0e62bf3@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/8041d0e62bf3039f22ef2aea3e367deb8f33f8e2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trinity Desktop Environment is a fork of KDE 3.5, intended to be the
logical continuation of 3.x series. Its aim is to feature a rich desktop
environment for Unix-like operating systems with a primary goal of
retaining a traditional, efficient and productive user interface.

In this initial commit, I updated the mirror list to include TDE.
---
 pkgs/build-support/fetchurl/mirrors.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 1dfe968f129e..1a4fd5a0902a 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -70,6 +70,11 @@ rec {
     ftp://ftp.funet.fi/pub/mirrors/ftp.kernel.org/pub/
   ];
 
+  # Trinity DE mirrors
+  tde = [
+    http://tde-mirror.yosemite.net/trinity/releases/
+  ];
+
   # Mirrors of ftp://ftp.kde.org/pub/kde/.
   kde = [
     "http://download.kde.org/download.php?url="
