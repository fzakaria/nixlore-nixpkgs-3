From: "acpuchades" <59510094+acpuchades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDicts.ca-es: init at 6.3.0.4
Date: Tue, 29 Dec 2026 22:12:49 +0000
Message-ID: <609165.patch.c73137a0fa13@nixpkgs.nixlore.dev>
In-Reply-To: <609165@nixpkgs.nixlore.dev>
References: <609165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609165/commits/c73137a0fa1373c603f49e0edb5034cc8c002868
X-GitHub-Login: acpuchades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index c2694b361f94..70cd1c6c8e2b 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -592,6 +592,24 @@ let
       dictFileName = "es_VE";
     };
 
+    # CATALAN
+
+    ca_ES = ca-es;
+    ca-es = mkDictFromLibreOffice {
+      shortName = "ca-es";
+      dictFileName = "ca_ES";
+      srcFileName = "ca";
+      sourceRoot = "ca/dictionaries";
+      readmeFile = "ca/README_ca.txt";
+      shortDescription = "Catalan (Spain)";
+      license =
+        with lib.licenses;
+        OR [
+          gpl2Plus
+          lgpl21Plus
+        ];
+    };
+
     # FRENCH
 
     fr-any = mkDictFromDicollecte {
