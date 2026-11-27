From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fcl: patch for octomap 2
Date: Fri, 27 Nov 2026 20:22:28 +0000
Message-ID: <594333.patch.6e0355b8036c@nixpkgs.nixlore.dev>
In-Reply-To: <594333@nixpkgs.nixlore.dev>
References: <594333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594333/commits/6e0355b8036ca968eeaa85087f781fdc036630d7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcl/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fc/fcl/package.nix b/pkgs/by-name/fc/fcl/package.nix
index de781eded5c1..4a8c525c8a44 100644
--- a/pkgs/by-name/fc/fcl/package.nix
+++ b/pkgs/by-name/fc/fcl/package.nix
@@ -19,6 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0f5lhg6f9np7w16s6wz4mb349bycil1irk8z8ylfjwllxi4n6x7a";
   };
 
+  # fix for octomap 2
+  # ref. https://github.com/flexible-collision-library/fcl/pull/672
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail \
+        "PUBLIC octomap" \
+        "PUBLIC octomap::octomap octomap::octomath"
+  '';
+
   nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = [
     eigen
