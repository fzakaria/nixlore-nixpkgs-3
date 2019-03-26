From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idrisPackages.glfw: Fix runtime
Date: Tue, 26 Mar 2019 03:12:04 +0000
Message-ID: <58320.patch.321ec862dec0@nixpkgs.nixlore.dev>
In-Reply-To: <58320@nixpkgs.nixlore.dev>
References: <58320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58320/commits/321ec862dec0bf7711793a60f0be95e70ee99801
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to run programs, pkgconfig needs to be present so it can tell
it where to find glfw3 and gl.
---
 pkgs/development/idris-modules/glfw.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/idris-modules/glfw.nix b/pkgs/development/idris-modules/glfw.nix
index 535f549a5ebe..882058bb1856 100644
--- a/pkgs/development/idris-modules/glfw.nix
+++ b/pkgs/development/idris-modules/glfw.nix
@@ -10,8 +10,14 @@ build-idris-package  {
 
   idrisDeps = [ effects ];
 
+  nativeBuildInputs = [ pkgs.pkgconfig ];
   extraBuildInputs = [ pkgs.glfw ];
 
+  postPatch = ''
+    substituteInPlace src/MakefileGlfw \
+      --replace glfw3 "glfw3 gl"
+  '';
+
   src = fetchFromGitHub {
     owner = "eckart";
     repo = "glfw-idris";
