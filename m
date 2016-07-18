From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doctl: add meta attribute, @siddharthist as maintainer
Date: Mon, 18 Jul 2016 13:47:36 +0000
Message-ID: <17066.patch.083403ebe9d8@nixpkgs.nixlore.dev>
In-Reply-To: <17066@nixpkgs.nixlore.dev>
References: <17066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17066/commits/083403ebe9d88bf5f180ba690f5f1025e969aaac
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      | 1 +
 pkgs/development/tools/doctl/default.nix | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 3d83a0a3a1c0..689cd8043a7a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -356,6 +356,7 @@
   sheganinans = "Aistis Raulinaitis <sheganinans@gmail.com>";
   shell = "Shell Turner <cam.turn@gmail.com>";
   shlevy = "Shea Levy <shea@shealevy.com>";
+  siddharthist = "Langston Barrett <langston.barrett@gmail.com>"
   simonvandel = "Simon Vandel Sillesen <simon.vandel@gmail.com>";
   sjagoe = "Simon Jagoe <simon@simonjagoe.com>";
   sjmackenzie = "Stewart Mackenzie <setori88@gmail.com>";
diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
index 2377d7f320de..48ab40ece7b6 100644
--- a/pkgs/development/tools/doctl/default.nix
+++ b/pkgs/development/tools/doctl/default.nix
@@ -12,4 +12,12 @@ buildGoPackage rec {
     rev = "${rev}";
     sha256 = "03z652fw0a628gv666w8vpi05a4sdilvs1j5scjhcbi82zsbkvma";
   };
+
+  meta = {
+    description = "A command line tool for DigitalOcean services";
+    homepage = "https://github.com/digitalocean/doctl";
+    license = stdenv.lib.licenses.apache2;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.siddharthist ];
+  };
 }
