From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-jgrpp: 0.73.5 -> 0.74.0
Date: Sun, 20 Dec 2026 20:42:13 +0000
Message-ID: <605198.patch.0806e2b2f1ce@nixpkgs.nixlore.dev>
In-Reply-To: <605198@nixpkgs.nixlore.dev>
References: <605198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605198/commits/0806e2b2f1ce51c933cf4503e4f75199827e6b09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 77c03f196727588e0845c3b52ea917fa91ad38ab)
---
 pkgs/by-name/op/openttd-jgrpp/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
index f45e9399fb9d..b7c2fc7c8990 100644
--- a/pkgs/by-name/op/openttd-jgrpp/package.nix
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -9,15 +9,18 @@
 openttd.overrideAttrs (
   finalAttrs: oldAttrs: {
     pname = "openttd-jgrpp";
-    version = "0.73.5";
+    version = "0.74.0";
 
     src = fetchFromGitHub {
       owner = "JGRennison";
       repo = "OpenTTD-patches";
       tag = "jgrpp-${finalAttrs.version}";
-      hash = "sha256-V5o2hkk2QNXy6GcmV6nuVuBQQfHdRLZhrW35VEasuF8=";
+      hash = "sha256-bkoxpndR6eUoKotKaPKXZ5BG4Xza2DtBF4NL5wmLxH0=";
     };
 
+    # openttd's CMake 4.5 fix is already in this source
+    patches = [ ];
+
     buildInputs = oldAttrs.buildInputs ++ [ zstd ];
 
     buildFlags = [
