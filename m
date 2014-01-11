From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libsoup: Run patchShebangs
Date: Sat, 11 Jan 2014 16:05:39 +0000
Message-ID: <1496.patch.49b668f5d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <1496@nixpkgs.nixlore.dev>
References: <1496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1496/commits/49b668f5d2b8d1104eb9f1764cc384024f5cf97a
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsoup/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index 99dc56722b90..121244745660 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
     sha256 = "04ma47hcrrbjp90r8jjn686cngnbgac24wgarpwwzlpg66wighva";
   };
 
+  patchPhase = ''
+    patchShebangs libsoup/
+    '';
+
   buildInputs = libintlOrEmpty ++ [ intltool python ];
   nativeBuildInputs = [ pkgconfig ];
   propagatedBuildInputs = [ glib libxml2 ]
