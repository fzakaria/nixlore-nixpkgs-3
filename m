From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix build on i686
Date: Sun, 20 Dec 2026 21:49:21 +0000
Message-ID: <605235.patch.534f3de42f62@nixpkgs.nixlore.dev>
In-Reply-To: <605235@nixpkgs.nixlore.dev>
References: <605235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605235/commits/534f3de42f623636945fad76c0c59abac108f11c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 18d93aea70f9..7a9eadfe8b38 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -7,6 +7,7 @@
   expat,
   fetchCrate,
   fetchFromGitLab,
+  fetchpatch,
   file,
   flex,
   glslang,
@@ -153,6 +154,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./opencl.patch
+
+    # Fix panfrost build on 32-bit
+    # FIXME: remove in 27.1
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/e47f53b945d1e9e1fe1d1ed617835c9d7aa0d470.diff";
+      hash = "sha256-gCqjy0stXtravZxAQeMElpR5hATUkZ7mnyt95h2Pp54=";
+    })
   ];
 
   postPatch = ''
