From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jquery-ui: patch CVE-2016-7103.
Date: Fri, 13 Mar 2020 09:24:05 +0000
Message-ID: <82475.patch.0316d36bc319@nixpkgs.nixlore.dev>
In-Reply-To: <82475@nixpkgs.nixlore.dev>
References: <82475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82475/commits/0316d36bc3195d3ab2a0e72b20453cba8d9ee010
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #57149.
---
 nixos/lib/testing/jquery-ui.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/jquery-ui.nix b/nixos/lib/testing/jquery-ui.nix
index abd59da2d285..44555d8c1405 100644
--- a/nixos/lib/testing/jquery-ui.nix
+++ b/nixos/lib/testing/jquery-ui.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchurl, fetchpatch, unzip }:
 
 stdenv.mkDerivation rec {
   name = "jquery-ui-1.11.4";
@@ -8,6 +8,14 @@ stdenv.mkDerivation rec {
     sha256 = "0ciyaj1acg08g8hpzqx6whayq206fvf4whksz2pjgxlv207lqgjh";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/jquery/jquery-ui/pull/1622.patch";
+      sha256 = "0ip563kz6lhwiims5djrxq3mvb7jx9yzkpsqxxhbi9n6qzz7y2az";
+      name = "CVE-2016-7103";
+    })
+  ];
+
   buildInputs = [ unzip ];
 
   installPhase =
