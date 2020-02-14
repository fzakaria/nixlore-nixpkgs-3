From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] stevenblack-hosts: fix formatting
Date: Fri, 14 Feb 2020 13:11:28 +0000
Message-ID: <80113.patch.fb2a4171e333@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/fb2a4171e3336f8bb7b8bba45bc98a1cb30f783e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/StevenBlack-hosts/default.nix  | 45 ++++++++++++-------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index 44459f5a5734..896608fb59bc 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -1,5 +1,10 @@
-{ stdenvNoCC, fetchFromGitHub, python3, lib
-, flags ? {} ,allowList ? ""}:
+{ stdenvNoCC
+, fetchFromGitHub
+, python3
+, lib
+, flags ? {}
+, allowList ? ""
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "StevenBlack-hosts";
@@ -8,27 +13,33 @@ stdenvNoCC.mkDerivation rec {
     owner = "StevenBlack";
     repo = "hosts";
     rev = version;
-    sha256 ="01 rijzfmvwfcirz94h74bx15maqdn9m01g7q197nvzxmr1fk60yd";
+    sha256 = "01rijzfmvwfcirz94h74bx15maqdn9m01g7q197nvzxmr1fk60yd";
   };
 
   inherit allowList;
-  passAsFile = ["allowList"];
+  passAsFile = [ "allowList" ];
   buildPhase =
     let
-      py = python3.withPackages (ps: with ps;[
-        lxml beautifulsoup4
-      ]);
-    in ''
-      ln -s $allowListPath whitelist
-      ${py}/bin/python updateHostsFile.py \
-        ${lib.cli.toGNUCommandLineShell
-          {} (flags // {
-            auto = true;
-            noupdate = true;
-            out = ".";
-          })
+      py = python3.withPackages (
+        ps: with ps;[
+          lxml
+          beautifulsoup4
+        ]
+      );
+    in
+      ''
+        ln -s $allowListPath whitelist
+        ${py}/bin/python updateHostsFile.py \
+          ${lib.cli.toGNUCommandLineShell
+        {} (
+        flags // {
+          auto = true;
+          noupdate = true;
+          out = ".";
         }
-    '';
+      )
+      }
+      '';
 
   installPhase = ''
     odir=$out/share/StevenBlack-hosts
