From: =?utf-8?q?David_P=C3=A4tzel?= <david.paetzel@informatik.uni-augsburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdirsyncer: fix Google Calendar synchronization
Date: Thu, 28 Feb 2019 13:45:11 +0000
Message-ID: <56520.patch.5ad7553a527a@nixpkgs.nixlore.dev>
In-Reply-To: <56520@nixpkgs.nixlore.dev>
References: <56520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56520/commits/5ad7553a527ad69c7f2d5642463f5d336a18beb4
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vdirsyncer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
index f538fcbe4ecf..11ba37f93dab 100644
--- a/pkgs/tools/misc/vdirsyncer/default.nix
+++ b/pkgs/tools/misc/vdirsyncer/default.nix
@@ -46,6 +46,10 @@ python3Packages.buildPythonApplication rec {
       url = https://github.com/pimutils/vdirsyncer/commit/29417235321c249c65904bc7948b066ef5683aee.patch;
       sha256 = "0zvr0y88gm3vprjcdzs4m151laa9qhkyi61rvrfdjmf42fwhbm80";
     })
+    (fetchpatch {
+      url = https://github.com/pimutils/vdirsyncer/pull/788.patch;
+      sha256 = "0vl942ii5iad47y63v0ngmhfp37n30nxyk4j7h64b95fk38vfwx9";
+    })
   ];
 
   postPatch = ''
