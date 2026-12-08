From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calibre: update meta attrs
Date: Tue, 08 Dec 2026 09:32:06 +0000
Message-ID: <599133.patch.62706d1bdfd0@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133/commits/62706d1bdfd090c6c8a5ace8c96189f454567d0a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* include `meta.problems."...".message` to guide darwin users to
  `calibre-bin`

Related to:
  https://github.com/NixOS/nixpkgs/pull/599133#issuecomment-7542457236
---
 pkgs/by-name/ca/calibre/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 9586d3b82814..46df74fc20f7 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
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
