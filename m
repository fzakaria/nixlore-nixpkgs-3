From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libnfc-nci: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:57:18 +0000
Message-ID: <605554.patch.7fbbd8a3c53c@nixpkgs.nixlore.dev>
In-Reply-To: <605554@nixpkgs.nixlore.dev>
References: <605554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605554/commits/7fbbd8a3c53c32a9ca678bbd5fb558254cdc5f7b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libnfc-nci/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnfc-nci/package.nix b/pkgs/by-name/li/libnfc-nci/package.nix
index a3038946c7d2..b47a6ef24098 100644
--- a/pkgs/by-name/li/libnfc-nci/package.nix
+++ b/pkgs/by-name/li/libnfc-nci/package.nix
@@ -19,9 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-eIYey7N3CWomEDYQ8OVdx/f6vZN+TavYhNMiYh5KJPo=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     autoreconfHook
+    pkg-config
   ];
 
   configureFlags = [
