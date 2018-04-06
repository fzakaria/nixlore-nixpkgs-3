From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager-qt: 0.52.80 -> 0.57.86.
Date: Fri, 06 Apr 2018 06:41:06 +0000
Message-ID: <38501.patch.b2dbff31ef47@nixpkgs.nixlore.dev>
In-Reply-To: <38501@nixpkgs.nixlore.dev>
References: <38501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38501/commits/b2dbff31ef474a96449975a2f995ec0859073a2a
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use SHA for rev instead of tag name as upstream has recreated tags.
---
 pkgs/applications/virtualization/virt-manager/qt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-manager/qt.nix b/pkgs/applications/virtualization/virt-manager/qt.nix
index 9316496a547e..ef067206b3b9 100644
--- a/pkgs/applications/virtualization/virt-manager/qt.nix
+++ b/pkgs/applications/virtualization/virt-manager/qt.nix
@@ -5,13 +5,13 @@
 
 mkDerivation rec {
   name = "virt-manager-qt-${version}";
-  version = "0.52.80";
+  version = "0.57.86";
 
   src = fetchFromGitHub {
     owner  = "F1ash";
     repo   = "qt-virt-manager";
-    rev    = "${version}";
-    sha256 = "131rs6c90vdf1j40qj7k6s939y8la9ma0q3labxb7ac3r8hvhn6a";
+    rev    = "ecd1612927a45c97e518ec83ad16f1a2ec158d6d";
+    sha256 = "12ajc7z2sd5rdfcklxl7hpcm29zwam0ag93948w49infzrrcnk6k";
   };
 
   cmakeFlags = [
