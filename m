From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yeswiki: Add meta
Date: Wed, 23 Dec 2026 17:28:36 +0000
Message-ID: <606549.patch.e07fc6c091d5@nixpkgs.nixlore.dev>
In-Reply-To: <606549@nixpkgs.nixlore.dev>
References: <606549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606549/commits/e07fc6c091d56237024e3ca847449c22525e7668
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223172836.v_y_isKV2Y_Yzes6dUF_gx276P-QVpLu-iCsdNFs71I@z>

---
 pkgs/by-name/ye/yeswiki/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index f79583e0a8df..75be82b83239 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchurl,
   unzip,
@@ -26,4 +27,12 @@ stdenv.mkDerivation {
     cp -R . $out/
     runHook postInstall
   '';
+
+  meta = {
+    description = "PHP based wiki system";
+    homepage = "https://yeswiki.net/";
+    donationPage = "https://yeswiki.net/?SoutenirYesWiki";
+    license = lib.licenses.agpl3Only;
+    maintainers = [];
+  };
 }
