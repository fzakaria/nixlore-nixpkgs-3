From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix allowUnfreePredicate example following the introduction of pname
Date: Thu, 07 Nov 2019 14:50:37 +0000
Message-ID: <72981.patch.b9ac3655fa80@nixpkgs.nixlore.dev>
In-Reply-To: <72981@nixpkgs.nixlore.dev>
References: <72981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72981/commits/b9ac3655fa80685939b97dd6ad772692f02e973a
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 doc/using/configuration.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/using/configuration.xml b/doc/using/configuration.xml
index a68ae739f52e..6406c3af3ec5 100644
--- a/doc/using/configuration.xml
+++ b/doc/using/configuration.xml
@@ -142,7 +142,7 @@
 <programlisting>
 {
   allowUnfreePredicate = (pkg: builtins.elem
-    (builtins.parseDrvName pkg.name).name [
+    (pkg.pname or (builtins.parseDrvName pkg.name).name) [
       "flashplayer"
       "vscode"
     ]);
