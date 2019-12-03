From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] restya-board: update to 0.6.7 and remove obsolete patch
Date: Tue, 03 Dec 2019 03:24:45 +0000
Message-ID: <74888.patch.01d32e2b3b67@nixpkgs.nixlore.dev>
In-Reply-To: <74888@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888/commits/01d32e2b3b67bd90597c4bfb9e3c6bfa927f6311
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2003.xml         | 11 +++++++++++
 pkgs/servers/web-apps/restya-board/default.nix     | 14 ++++++++++----
 .../web-apps/restya-board/fix_request-uri.patch    | 12 ------------
 3 files changed, 21 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/restya-board/fix_request-uri.patch

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 5744de96b74b..a2f1a7ad8e0c 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -355,6 +355,17 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
        now uses the short rather than full version string.
      </para>
    </listitem>
+   <listitem>
+    <para>
+     Restya-Board has been upgraded from 6.0 to 6.7, improving security and
+     adding features but with potential incompatibilities.
+    </para>
+    <para>
+     Please note: When upgrading this software, you have to run the database
+     migration scripts manually. You can find them in the source repository
+     under /sql.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
index 5c105e85a872..ca692017b091 100644
--- a/pkgs/servers/web-apps/restya-board/default.nix
+++ b/pkgs/servers/web-apps/restya-board/default.nix
@@ -15,12 +15,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  pname = "rstya-board";
-  version = "0.6";
+  pname = "restya-board";
+  version = "0.6.7";
 
   src = fetchurl {
     url = "https://github.com/RestyaPlatform/board/releases/download/v${version}/board-v${version}.zip";
-    sha256 = "1js8c69qmga7bikp66fqhch3n2vw49918z32q88lz3havqzai8gd";
+    sha256 = "07xiakk8fljc79qi80n5945hy2rqrc8kn2i7d49rri2f440wv51i";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     unzip -d $out $src
 
     cd $out
-    patch -p1 < ${./fix_request-uri.patch}
 
     chmod +x $out/server/php/shell/*.sh
 
@@ -41,6 +40,13 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Web-based kanban board";
+    longDescription = ''
+      An open Source Trello-like Kanban-Board based on the Restya platform.
+      Please note: When updating this software, you have to run the database
+      migration scripts manually. You can find them at in the source repository
+      under /sql. More detailed instructions can be found at
+      https://github.com/RestyaPlatform/board/tree/v0.6.7#upgrade
+    '';
     license = licenses.osl3;
     homepage = http://restya.com;
     maintainers = with maintainers; [ tstrobel ];
diff --git a/pkgs/servers/web-apps/restya-board/fix_request-uri.patch b/pkgs/servers/web-apps/restya-board/fix_request-uri.patch
deleted file mode 100644
index 9b96756e8299..000000000000
--- a/pkgs/servers/web-apps/restya-board/fix_request-uri.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/server/php/R/r.php b/server/php/R/r.php
---- a/server/php/R/r.php
-+++ b/server/php/R/r.php
-@@ -18,7 +18,7 @@ $r_debug = '';
- $authUser = $client = $form = array();
- $_server_protocol = (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] != 'off') ? 'https' : 'http';
- $_server_domain_url = $_server_protocol . '://' . $_SERVER['HTTP_HOST']; // http://localhost
--header('x-response-url:' . $_SERVER[REQUEST_URI]);
-+header('x-response-url:' . $_SERVER['REQUEST_URI']);
- header('Access-Control-Allow-Origin: *');
- header('Access-Control-Allow-Methods: *');
- require_once '../config.inc.php';
