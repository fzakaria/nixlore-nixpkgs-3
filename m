From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] proot: fix cross compilation
Date: Sat, 13 Apr 2019 16:32:22 +0000
Message-ID: <59407.patch.05fa593272d1@nixpkgs.nixlore.dev>
In-Reply-To: <59407@nixpkgs.nixlore.dev>
References: <59407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59407/commits/05fa593272d113b056b0ed9cdb5aa69ac5397569
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52566c3b7b5f96d198dd6e57e2db37012fd9b71b)
---
 pkgs/tools/system/proot/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index 1d72429323d8..8f4cc1ae6716 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -11,6 +11,11 @@
     owner = "proot-me";
   };
 
+  postPatch = ''
+    # our cross machinery defines $CC and co just right
+    sed -i /CROSS_COMPILE/d src/GNUmakefile
+  '';
+
   buildInputs = [ talloc ];
   nativeBuildInputs = [ docutils ];
 
