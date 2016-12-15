From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simp_le: switch to zenhack/simp_le
Date: Thu, 15 Dec 2016 12:52:10 +0000
Message-ID: <21174.patch.c16ac10c13f3@nixpkgs.nixlore.dev>
In-Reply-To: <21174@nixpkgs.nixlore.dev>
References: <21174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21174/commits/c16ac10c13f3cab1ebe39e72084b216770b07271
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kuba/simp_le seems unmaintained
---
 pkgs/tools/admin/simp_le/default.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index 24bfe043b9d7..3bb5b0a9ec84 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -1,23 +1,16 @@
 { stdenv, fetchFromGitHub, fetchpatch, pythonPackages }:
 
 pythonPackages.buildPythonApplication rec {
-  name = "simp_le-2016-04-17";
+  name = "simp_le-2016-12-16";
 
   src = fetchFromGitHub {
-    owner = "kuba";
+    owner = "zenhack";
     repo = "simp_le";
-    rev = "3a103b76f933f9aef782a47401dd2eff5057a6f7";
-    sha256 = "0x8gqazn09m30bn1l7xnf8snhbb7yz7sb09imciqmm4jqdvn797z";
+    rev = "63a43b8547cd9fbc87db6bcd9497c6e37f73abef";
+    sha256 = "04dr8lvcpi797722lsy06nxhlihrxdqgdy187pg3hl1ki2iq3ixx";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/kuba/simp_le/commit/4bc788fdd611c4118c3f86b5f546779723aca5a7.patch";
-      sha256 = "0036p11qn3plydv5s5z6i28r6ihy1ipjl0y8la0izpkiq273byfc";
-    })
-  ];
-
-  propagatedBuildInputs = with pythonPackages; [ acme_0_5_0 ];
+  propagatedBuildInputs = with pythonPackages; [ acme ];
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
