From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puddletag: 1.1.1 -> 1.2.0
Date: Tue, 29 Nov 2016 02:58:42 +0000
Message-ID: <20784.patch.66fb5ac22276@nixpkgs.nixlore.dev>
In-Reply-To: <20784@nixpkgs.nixlore.dev>
References: <20784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20784/commits/66fb5ac222767f8650c3ea3e4de1dc81c44bb3fd
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puddletag/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
index b8213f4d9f48..631a5701591d 100644
--- a/pkgs/applications/audio/puddletag/default.nix
+++ b/pkgs/applications/audio/puddletag/default.nix
@@ -2,19 +2,20 @@
 
 let
   pypkgs = python2Packages;
+  pname = "puddletag";
 
 in pypkgs.buildPythonApplication rec {
-  name = "puddletag-${version}";
-  version = "1.1.1";
+  name = "${pname}-${version}";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "keithgg";
-    repo = "puddletag";
-    rev = version;
-    sha256 = "0zmhc01qg64fb825b3kj0mb0r0d9hms30nqvhdks0qnv7ahahqrx";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1g6wa91awy17z5b704yi9kfynnvfm9lkrvpfvwccscr1h8s3qmiz";
   };
 
-  sourceRoot = "${name}-src/source";
+  sourceRoot = "${pname}-v${version}-src/source";
 
   disabled = pypkgs.isPy3k; # work to support python 3 has not begun
 
