From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fcl: patch for octomap 2
Date: Fri, 27 Nov 2026 20:22:28 +0000
Message-ID: <594333.patch.826e3e3e19c4@nixpkgs.nixlore.dev>
In-Reply-To: <594333@nixpkgs.nixlore.dev>
References: <594333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594333/commits/826e3e3e19c429bff6fc7c88ea71dbe5e0ab02e9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcl/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/fc/fcl/package.nix b/pkgs/by-name/fc/fcl/package.nix
index de781eded5c1..7ab52c18f3c8 100644
--- a/pkgs/by-name/fc/fcl/package.nix
+++ b/pkgs/by-name/fc/fcl/package.nix
@@ -19,6 +19,26 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0f5lhg6f9np7w16s6wz4mb349bycil1irk8z8ylfjwllxi4n6x7a";
   };
 
+  # fix for octomap 2
+  # ref. https://github.com/flexible-collision-library/fcl/pull/672
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "find_package(octomap QUIET)" \
+        "find_package(octomap REQUIRED CONFIG)" \
+      --replace-fail \
+        "TARGET octomap" \
+        "TARGET octomap::octomap"
+
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail \
+        "TARGET octomap" \
+        "TARGET octomap::octomap" \
+      --replace-fail \
+        "PUBLIC octomap" \
+        "PUBLIC octomap::octomap octomap::octomath"
+  '';
+
   nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = [
     eigen
