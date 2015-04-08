From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] inkscape: patch to build with clang (Darwin)
Date: Wed, 08 Apr 2015 05:08:49 +0000
Message-ID: <7257.patch.22dfdbd2cfea@nixpkgs.nixlore.dev>
In-Reply-To: <7257@nixpkgs.nixlore.dev>
References: <7257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7257/commits/22dfdbd2cfea054697864ee3b60c911602d40d77
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index c370cc069c51..ca52a4f2766d 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs share/extensions
+  ''
+  # Clang gets misdetected, so hardcode the right answer
+  + stdenv.lib.optionalString (stdenv.cc.cc.isClang or false) ''
+    substituteInPlace src/ui/tool/node.h \
+      --replace "#if __cplusplus >= 201103L" "#if true"
   '';
 
   propagatedBuildInputs = [
