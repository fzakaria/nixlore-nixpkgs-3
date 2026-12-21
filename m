From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] libaudclient: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:14 +0000
Message-ID: <605490.patch.1e2b837a037c@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/1e2b837a037ca9e69610535d8c3e4912b7c7abce
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libaudclient/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libaudclient/package.nix b/pkgs/by-name/li/libaudclient/package.nix
index 081a4e20419a..1e42c592fa89 100644
--- a/pkgs/by-name/li/libaudclient/package.nix
+++ b/pkgs/by-name/li/libaudclient/package.nix
@@ -16,7 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0nhpgz0kg8r00z54q5i96pjk7s57krq3fvdypq496c7fmlv9kdap";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    dbus-glib # dbus-binding-tool
+  ];
   buildInputs = [
     glib
     dbus-glib
