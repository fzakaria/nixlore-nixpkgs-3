From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] Document screen incompatibility
Date: Sat, 17 Jan 2015 10:39:07 +0000
Message-ID: <5811.patch.9ad2b0988b20@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/9ad2b0988b204254a2b7e0fcea769b7139070e18
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 997531d172ea3296099186101a132a15f0c114ad)
---
 nixos/doc/manual/release-notes/rl-1412.xml | 4 ++++
 pkgs/tools/misc/screen/default.nix         | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1412.xml b/nixos/doc/manual/release-notes/rl-1412.xml
index eca8ff466743..86b11966c76d 100644
--- a/nixos/doc/manual/release-notes/rl-1412.xml
+++ b/nixos/doc/manual/release-notes/rl-1412.xml
@@ -43,6 +43,10 @@ services.httpd.package = pkgs.apacheHttpd_2_2;
   values for that setting is available at <link
   xlink:href="https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"/>.</para></listitem>
 
+  <listitem><para>GNU screen has been updated to 4.2.1, which breaks
+  the ability to connect to sessions created by older versions of
+  screen.</para></listitem>
+
 </itemizedlist>
 
 </para>
diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index daf9d3444009..d4377c14fad4 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = http://www.gnu.org/software/screen/;
-    description = "a window manager that multiplexes a physical terminal";
+    description = "A window manager that multiplexes a physical terminal";
     license = stdenv.lib.licenses.gpl2Plus;
 
     longDescription =
