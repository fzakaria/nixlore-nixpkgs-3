From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klavaro: 3.08 -> 3.09, patch format-string, espeak support
Date: Tue, 09 Jul 2019 10:58:30 +0000
Message-ID: <64488.patch.a4d8cd5d1914@nixpkgs.nixlore.dev>
In-Reply-To: <64488@nixpkgs.nixlore.dev>
References: <64488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64488/commits/a4d8cd5d19147668186020244fadd81fe0fc2fc0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/klavaro/default.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
index 4cea30c79e6d..aeb2e2961d2c 100644
--- a/pkgs/games/klavaro/default.nix
+++ b/pkgs/games/klavaro/default.nix
@@ -1,17 +1,38 @@
-{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, curl, gtk3 }:
+{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, curl, gtk3, espeak }:
 
 stdenv.mkDerivation rec {
   name = "klavaro-${version}";
-  version = "3.08";
+  version = "3.09";
 
   src = fetchurl {
     url = "mirror://sourceforge/klavaro/${name}.tar.bz2";
-    sha256 = "0qmvr6d8wshwp0xvk5wbig4vlzxzcxrakhyhd32v8v3s18nhqsrc";
+    sha256 = "12gml7h45b1w9s318h0d5wxw92h7pgajn2kh57j0ak9saq0yb0wr";
   };
 
   nativeBuildInputs = [ intltool makeWrapper pkgconfig ];
   buildInputs = [ curl gtk3 ];
 
+  patches = [ (builtins.toFile "format-string" ''
+    Index: src/top10.c
+    ===================================================================
+    diff --git a/src/top10.c b/src/top10.c
+    --- a/src/top10.c	(revision 105)
+    +++ b/src/top10.c	(working copy)
+    @@ -845,7 +845,7 @@
+     		curl_easy_setopt (curl, CURLOPT_WRITEDATA, fh);
+     		curl_easy_setopt (curl, CURLOPT_SSL_VERIFYPEER, 0L);
+     		fail = curl_easy_perform (curl);
+    -		if (fail) g_message (curl_easy_strerror (fail));
+    +		if (fail) g_message ("error in download: %s", curl_easy_strerror (fail));
+     		fclose (fh);
+     	}
+     	curl_easy_cleanup (curl);
+  '') ];
+
+  postPatch = ''
+    substituteInPlace src/tutor.c --replace '"espeak ' '"${espeak}/bin/espeak '
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/klavaro \
       --prefix LD_LIBRARY_PATH : $out/lib
