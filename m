From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] iconpack-jade: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:24 +0000
Message-ID: <605494.patch.9a0bbd9a1c74@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/9a0bbd9a1c74a3a3091099d80cbc5a28dbe956b2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ic/iconpack-jade/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/iconpack-jade/package.nix b/pkgs/by-name/ic/iconpack-jade/package.nix
index 5cd4c6c50652..a3b862b60752 100644
--- a/pkgs/by-name/ic/iconpack-jade/package.nix
+++ b/pkgs/by-name/ic/iconpack-jade/package.nix
@@ -17,7 +17,13 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "0pwz3l5i93s84iwkn1jq8a150ma96788a0n41xq2cgy00j8h8xh0";
   };
 
-  nativeBuildInputs = [ gtk3 ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
+  ];
 
   propagatedBuildInputs = [
     hicolor-icon-theme
