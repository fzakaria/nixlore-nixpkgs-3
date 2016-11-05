From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] kimageformats: depend on karchive and ilmbase
Date: Sat, 05 Nov 2016 19:53:42 +0000
Message-ID: <20197.patch.a94e3bb58797@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/a94e3bb5879756bf2bf029550716e014230d0a0f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9fa71cd8df3b85252fbf606f4be5fc11296e3ad)
---
 .../libraries/kde-frameworks/kimageformats.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
index f05da98f5534..631cac4217c8 100644
--- a/pkgs/development/libraries/kde-frameworks/kimageformats.nix
+++ b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
@@ -1,11 +1,14 @@
-{ kdeFramework, lib
-, ecm
-, ilmbase
+{
+  kdeFramework, lib,
+  ecm,
+  ilmbase, karchive
 }:
 
 kdeFramework {
   name = "kimageformats";
   meta = { maintainers = [ lib.maintainers.ttuegel ]; };
   nativeBuildInputs = [ ecm ];
+  buildInputs = [ ilmbase ];
+  propagatedBuildInputs = [ karchive ];
   NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
 }
