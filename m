From: "roxma" <roxma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix proxychains ld flags
Date: Fri, 25 Nov 2016 02:53:38 +0000
Message-ID: <20355.c262871154@nixpkgs.nixlore.dev>
In-Reply-To: <20355@nixpkgs.nixlore.dev>
References: <20355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20355#issuecomment-262871154
X-GitHub-Login: roxma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  just updated the PR, I pull all the commits as patch on the `configure` file until I reach a working one.


====
EDIT:

```diff
diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
index ed19f9d..f40a392 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub } :
+{ stdenv, fetchpatch, fetchFromGitHub } :
 stdenv.mkDerivation rec {
   name = "proxychains-${version}";
   version = "4.2.0";
@@ -16,4 +16,37 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.linux;
   };
+
+  patches = [
+
+    /* fix ld flags */
+
+    /* Fix library settings. */
+    (fetchpatch {
+     url = https://github.com/haad/proxychains/commit/2eb641758ba15d9f931e6b599ef14523d5ebf6d5.patch;
+     sha256 = "1rzwg7vrrlpjf0s4m5gbzfhb75ahwcm2m9x4l7w3n92gfzb066b5";
+     })
+     /* Add OS specific LD, C flags this enables use to use -pthread and -lpt… */
+    (fetchpatch {
+     url = https://github.com/haad/proxychains/commit/fb30a834a797c7e1a924f46d6746f3c230298e1d.patch;
+     sha256 = "1viwqm8bd0q696kfr6wjzv2hca25inxw727cyapsjffi1scq6d9c";
+     })
+     /* Use same LD parameters where is it possible. */
+    (fetchpatch {
+     url = https://github.com/haad/proxychains/commit/93bbad6ccbe6006a909c094e22569a9ed2d207fa.patch;
+     sha256 = "05vvwa5whi34l8wbzkhhqyfss5xh0f9gbw8859c7592n069875ib";
+     })
+     /* Make linux and mac options similar.*/
+    (fetchpatch {
+     url = https://github.com/haad/proxychains/commit/dcbafb0279a5e0e4dc1055afb533d3909327b6bb.patch;
+     sha256 = "1ydicfja68z984pqqh90689cacv8xyfr935h1qh40xbbsd84vd44";
+     })
+     /* Fix Linux compile issue */
+    (fetchpatch {
+     url = https://github.com/haad/proxychains/commit/86dfc828f196c255a18d6730cd16816b35e2fbaf.patch;
+     sha256 = "1113yjwyj17kfq23aw4gk9vaw8m47l2n45ffj8chlis8wyqphm8g";
+     })
+
+  ];
+
 }

```
