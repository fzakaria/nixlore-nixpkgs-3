From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] netbsd.games: disable more games on darwin
Date: Sat, 28 Apr 2018 01:39:03 +0000
Message-ID: <39636.patch.0be563713997@nixpkgs.nixlore.dev>
In-Reply-To: <39636@nixpkgs.nixlore.dev>
References: <39636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39636/commits/0be5637139970d5ae6aef1999769b600765a95f6
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 33 +++++++++++++++----------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 343b61bab383..ecd09eaff807 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -381,19 +381,26 @@ in rec {
       # to build but need to look at how to implement stuff in
       # Linux. macOS is missing gettime. TODO try to get these
       # working.
-      substituteInPlace Makefile \
-        ${lib.optionalString stdenv.isDarwin "--replace adventure ''"} \
-        --replace atc "" \
-        --replace boggle "" \
-        --replace dm "" \
-        --replace fortune "" \
-        --replace hunt "" \
-        --replace larn "" \
-        --replace phantasia "" \
-        --replace rogue "" \
-        --replace sail "" \
-        --replace trek "" \
-        --replace dab ""
+      disableGame() {
+        substituteInPlace Makefile --replace $1 ""
+      }
+
+      disableGame atc
+      disableGame boggle
+      disableGame dm
+      disableGame fortune
+      disableGame hunt
+      disableGame larn
+      disableGame phantasia
+      disableGame rogue
+      disableGame sail
+      disableGame trek
+      disableGame dab
+      ${lib.optionalString stdenv.isDarwin "disableGame adventure"}
+      ${lib.optionalString stdenv.isDarwin "disableGame factor"}
+      ${lib.optionalString stdenv.isDarwin "disableGame gomoku"}
+      ${lib.optionalString stdenv.isDarwin "disableGame mille"}
+
       substituteInPlace Makefile.inc \
         --replace 2555 555 \
         --replace 2550 550
