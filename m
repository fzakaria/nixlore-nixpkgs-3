From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: fix pkgconfig
Date: Tue, 02 Feb 2016 11:45:08 +0000
Message-ID: <12766.patch.3cc1d6292f75@nixpkgs.nixlore.dev>
In-Reply-To: <12766@nixpkgs.nixlore.dev>
References: <12766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12766/commits/3cc1d6292f757916c58e843a159f96f596239dda
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index cac8f10d37aa..27db779182da 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation (rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    ln -s $out/lib/pkgconfig/libxml-2.0.pc $out/lib/pkgconfig/libxml2.pc
+  '';
+
   meta = {
     homepage = http://xmlsoft.org/;
     description = "An XML parsing library for C";
