From: "Brayden Willenborg" <bitbucket@willenborg.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gucci: init at 0.1.0
Date: Tue, 06 Nov 2018 01:33:33 +0000
Message-ID: <49813.patch.8dc6ed14a62d@nixpkgs.nixlore.dev>
In-Reply-To: <49813@nixpkgs.nixlore.dev>
References: <49813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49813/commits/8dc6ed14a62d50473027ef7848e7685972e25903
X-GitHub-Login: braydenjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gucci/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix   | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/gucci/default.nix b/pkgs/tools/text/gucci/default.nix
index 21aa5d04dc19..a04a2c65e7c3 100644
--- a/pkgs/tools/text/gucci/default.nix
+++ b/pkgs/tools/text/gucci/default.nix
@@ -15,7 +15,9 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  buildFlags = "--tags release";
+  buildFlagsArray = ''
+    -ldflags=-X main.AppVersion=${version}
+  '';
 
   meta = with stdenv.lib; {
     description = "A simple CLI templating tool written in golang";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8aa4618fad2..65f72aca44d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -702,6 +702,8 @@ with pkgs;
 
   gitter = callPackage  ../applications/networking/instant-messengers/gitter { };
 
+  gucci = callPackage ../tools/text/gucci { };
+
   grc = callPackage ../tools/misc/grc { };
 
   green-pdfviewer = callPackage ../applications/misc/green-pdfviewer {
