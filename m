From: "Nathan Yong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] watson: use expected pname in NixOS package
Date: Mon, 01 Jul 2019 01:57:30 +0000
Message-ID: <63972.patch.50855c5141d2@nixpkgs.nixlore.dev>
In-Reply-To: <63972@nixpkgs.nixlore.dev>
References: <63972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63972/commits/50855c5141d2f2d3ffc0c32dd457f7717e5b271b
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/watson/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
index 3c3e238eab88..cf23171ba1e7 100644
--- a/pkgs/applications/office/watson/default.nix
+++ b/pkgs/applications/office/watson/default.nix
@@ -3,11 +3,12 @@
 with pythonPackages;
 
 buildPythonApplication rec {
-  pname = "td-watson";
+  pname = "watson";
   version = "1.7.0";
 
   src = fetchPypi {
-    inherit version pname;
+    inherit version;
+    pname = "td-watson";
     sha256 = "249313996751f32f38817d424cbf8d74956461df1439f0ee3a962fcc3c77225d";
   };
 
