From: "Attila Sztupak" <attila.sztupak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crashplan: added myself as maintainer
Date: Fri, 26 Sep 2014 13:19:03 +0000
Message-ID: <4282.patch.de7da7c4fe08@nixpkgs.nixlore.dev>
In-Reply-To: <4282@nixpkgs.nixlore.dev>
References: <4282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4282/commits/de7da7c4fe08f891ae6207d48f5ac147a42a4859
X-GitHub-Login: sztupi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                            | 1 +
 pkgs/applications/backup/crashplan/default.nix | 5 +++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index da67717ce094..ca846282a702 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -120,6 +120,7 @@
   skeidel = "Sven Keidel <svenkeidel@gmail.com>";
   smironov = "Sergey Mironov <ierton@gmail.com>";
   sprock = "Roger Mason <rmason@mun.ca>";
+  sztupi = "Attila Sztupak <attila.sztupak@gmail.com>";
   tailhook = "Paul Colomiets <paul@colomiets.name>";
   thammers = "Tobias Hammerschmidt <jawr@gmx.de>";
   the-kenny = "Moritz Ulrich <moritz@tarn-vedra.de>";
diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index 7988042fe4f6..8359c0dbc392 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -12,10 +12,11 @@ in stdenv.mkDerivation rec {
 
   srcs = [ crashPlanArchive ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "An online/offline backup solution";
     homepage = "http://www.crashplan.org";
-    license = stdenv.lib.licenses.unfree;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ sztupi ];
   };
 
   buildInputs = [ makeWrapper cpio ];
