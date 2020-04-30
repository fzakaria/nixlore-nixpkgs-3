From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: Patch loader for $WORDPRESS_CONFIG
Date: Thu, 30 Apr 2020 07:00:52 +0000
Message-ID: <86377.patch.1329878ccc54@nixpkgs.nixlore.dev>
In-Reply-To: <86377@nixpkgs.nixlore.dev>
References: <86377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86377/commits/1329878ccc54b80860939da4d83eb42ce5064c55
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/default.nix        |  4 ++++
 .../web-apps/wordpress/wordpress-wp-config.patch   | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/servers/web-apps/wordpress/wordpress-wp-config.patch

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 9cab8c4a9bab..1f173a975dbf 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "10zjgbr96ri87r5v7860vg5ndbnjfhjhily4m9nyl60f1lbjdhrr";
   };
 
+  # exposes $WORDPRESS_CONFIG variable to configure wp-config.php path
+  # upstream issue: https://core.trac.wordpress.org/ticket/41710
+  patches = [ ./wordpress-wp-config.patch ];
+
   installPhase = ''
     mkdir -p $out/share/wordpress
     cp -r . $out/share/wordpress
diff --git a/pkgs/servers/web-apps/wordpress/wordpress-wp-config.patch b/pkgs/servers/web-apps/wordpress/wordpress-wp-config.patch
new file mode 100644
index 000000000000..827f00922ea3
--- /dev/null
+++ b/pkgs/servers/web-apps/wordpress/wordpress-wp-config.patch
@@ -0,0 +1,14 @@
+--- a/wp-load.php
++++ b/wp-load.php
+@@ -31,7 +31,10 @@
+  *
+  * If neither set of conditions is true, initiate loading the setup process.
+  */
+-if ( file_exists( ABSPATH . 'wp-config.php' ) ) {
++if ( !empty( getenv( 'WORDPRESS_CONFIG' ) ) && file_exists( getenv( 'WORDPRESS_CONFIG' ) )  ) {
++	/** Patched by NixOS */
++	require_once( getenv( 'WORDPRESS_CONFIG' ) );
++} elseif ( file_exists( ABSPATH . 'wp-config.php' ) ) {
+ 
+ 	/** The config file resides in ABSPATH */
+ 	require_once( ABSPATH . 'wp-config.php' );
