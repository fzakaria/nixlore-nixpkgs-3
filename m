From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox: 63.0.1 -> 63.0.3
Date: Sat, 17 Nov 2018 00:53:37 +0000
Message-ID: <50484.patch.917309fa62f4@nixpkgs.nixlore.dev>
In-Reply-To: <50484@nixpkgs.nixlore.dev>
References: <50484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50484/commits/917309fa62f411ed3aa87904f20fd716d936a670
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages.nix         | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 3bdf3685a1f6..bcd4ebbd2386 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -14,22 +14,14 @@ rec {
 
   firefox = common rec {
     pname = "firefox";
-    ffversion = "63.0.1";
+    ffversion = "63.0.3";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${ffversion}/source/firefox-${ffversion}.source.tar.xz";
-      sha512 = "29acad70259d71a924cbaf4c2f01fb034cf8090759b3a2d74a5eabc2823f83b6508434e619d8501d3930702e2bbad373581a70e2ce57aead9af77fc42766fbe2";
+      sha512 = "319bdkvk1r53i8l9ilz9ffllp2yxn02glhjsf26bqchw0c4ym8y6d62j1g7s55lddzqka3kcsmzba0k8wna1aw3pydf7v84nyhaw1bc";
     };
 
     patches = nixpkgsPatches ++ [
       ./no-buildconfig.patch
-      # this is only required for version 63.0,  version 63.0.3 onwards will
-      # carry the patch
-      # bug report: https://bugzilla.mozilla.org/show_bug.cgi?id=1503401
-      (fetchpatch {
-        name = "fix-rust-cbindgen-breaking-change.patch";
-        url = "https://hg.mozilla.org/releases/mozilla-release/raw-rev/22273af49058";
-        sha256 = "1kvswbr1jxigli6s5jh3cr21153jx6mlyxf4a39510y3dg19ls0a";
-      })
     ];
 
     extraNativeBuildInputs = [ python3 ];
