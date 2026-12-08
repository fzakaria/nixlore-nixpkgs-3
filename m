From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calibre: update meta attrs
Date: Tue, 08 Dec 2026 09:32:06 +0000
Message-ID: <599133.patch.5a387c7d3f7f@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133/commits/5a387c7d3f7ff4abe27e036d6a5d01e0681f24cc
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* include `meta.problems."...".message` to guide darwin users to
  `calibre-bin`

Related to:
  https://github.com/NixOS/nixpkgs/pull/599133#issuecomment-7542457236
---
 pkgs/by-name/ca/calibre/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 9586d3b82814..dee4986d7661 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -60,12 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
       debian-tag = "${finalAttrs.version}+${debian-source}";
     in
     [
-      #  allow for plugin update check, but no calibre version check
-      (fetchpatch {
-        name = "0001-only-plugin-update-${debian-tag}.patch";
-        url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/0001-only-plugin-update.patch";
+    #  allow for plugin update check, but no calibre version check
+    (fetchpatch {
+    name = "0001-only-plugin-update-${debian-tag}.patch";
+    url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/0001-only-plugin-update.patch";
         hash = "sha256-2QhNf9CBxvoMiK9ZqBWnA/zdcIYpY+HGG0uguUZbinw=";
-      })
+    })
       (fetchpatch {
         name = "0007-Hardening-Qt-code-${debian-tag}.patch";
         url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/hardening/0007-Hardening-Qt-code.patch";
@@ -339,6 +339,11 @@ stdenv.mkDerivation (finalAttrs: {
       sempiternal-aurora
     ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
+  }
+  // (lib.optionalAttrs stdenv.hostPlatform.isDarwin) {
+    problems."darwin-use-calibre-bin-instead" = {
+      kind = "broken";
+      message = "source builds on darwin are not supported by upstream, use pre-built binary provided by `calibre-bin`";
+    };
   };
 })
