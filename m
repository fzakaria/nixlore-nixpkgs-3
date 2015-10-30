From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] ark: wrap with paths to wrapper programs
Date: Fri, 30 Oct 2015 21:47:53 +0000
Message-ID: <10731.patch.f817b8ab94f3@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/f817b8ab94f3074d383ac1edae1e2c929f48c9b5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/ark.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/kde-apps-15.08/ark.nix b/pkgs/applications/kde-apps-15.08/ark.nix
index ce984f951f14..36a1ca7cfbd7 100644
--- a/pkgs/applications/kde-apps-15.08/ark.nix
+++ b/pkgs/applications/kde-apps-15.08/ark.nix
@@ -14,8 +14,17 @@
 , kpty
 , kwidgetsaddons
 , libarchive
+, p7zip
+, unrar
+, unzipNLS
+, zip
 }:
 
+let PATH = lib.makeSearchPath "bin" [
+      p7zip unrar unzipNLS zip
+    ];
+in
+
 kdeApp {
   name = "ark";
   nativeBuildInputs = [
@@ -38,6 +47,10 @@ kdeApp {
     ki18n
     kio
   ];
+  postInstall = ''
+    wrapQtProgram "$out/bin/ark" \
+        --prefix PATH : "${PATH}"
+  '';
   meta = {
     license = with lib.licenses; [ gpl2 lgpl3 ];
     maintainers = [ lib.maintainers.ttuegel ];
