From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@ens.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs manual: more extensible example
Date: Thu, 19 May 2016 11:59:54 +0000
Message-ID: <15557.patch.f80ab9a41f9d@nixpkgs.nixlore.dev>
In-Reply-To: <15557@nixpkgs.nixlore.dev>
References: <15557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15557/commits/f80ab9a41f9dba058c158a7645df634603fc4835
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By checking if the package name appears in a list, this new example allows for easy user-customization.
---
 doc/configuration.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index ffeb7cf554bd..caff1e510cdd 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -46,10 +46,10 @@ $ export NIXPKGS_ALLOW_UNFREE=1
 allowUnfreePredicate = (pkg: ...);
 </programlisting>
 
-    Example to allow flash player only:
+    Example to allow flash player and visual studio code only:
 
 <programlisting>
-allowUnfreePredicate = (pkg: pkgs.lib.hasPrefix "flashplayer-" pkg.name);
+allowUnfreePredicate = with builtins; (pkg: elem (parseDrvName pkg.name).name [ "flashplayer" "vscode" ]);
 </programlisting>
 
     </para>
