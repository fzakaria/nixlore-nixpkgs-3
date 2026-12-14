From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-jgrpp: 0.73.5 -> 0.74.0
Date: Mon, 14 Dec 2026 13:14:36 +0000
Message-ID: <602316.patch.77c03f196727@nixpkgs.nixlore.dev>
In-Reply-To: <602316@nixpkgs.nixlore.dev>
References: <602316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602316/commits/77c03f196727588e0845c3b52ea917fa91ad38ab
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
