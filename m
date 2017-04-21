From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] terminology: set HOME for compilation with efl-1.19.0
Date: Fri, 21 Apr 2017 17:54:10 +0000
Message-ID: <25095.patch.c012b83919cc@nixpkgs.nixlore.dev>
In-Reply-To: <25095@nixpkgs.nixlore.dev>
References: <25095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25095/commits/c012b83919ccb303e664d5e1b3aec791bcd01bf6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/terminology.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/enlightenment/terminology.nix b/pkgs/desktops/enlightenment/terminology.nix
index fc36a7e7a656..1be294a5b189 100644
--- a/pkgs/desktops/enlightenment/terminology.nix
+++ b/pkgs/desktops/enlightenment/terminology.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     "-I${efl}/include/ethumb-1"
   ];
 
+  preConfigure = ''
+    export HOME="$TEMPDIR"
+  '';
+
   meta = {
     description = "The best terminal emulator written with the EFL";
     homepage = http://enlightenment.org/;
