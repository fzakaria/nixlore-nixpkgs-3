From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] singular.i686-linux: turn off stackprotector hardening
Date: Tue, 09 Feb 2016 15:48:11 +0000
Message-ID: <12895.patch.025cedc6067e@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/025cedc6067e60533cea7afb467042f9ac2e65a8
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/singular/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
index 8bae1d6206d0..a0fdf7c82395 100644
--- a/pkgs/applications/science/math/singular/default.nix
+++ b/pkgs/applications/science/math/singular/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     find . -exec sed -e 's@/bin/uname@${coreutils}&@g' -i '{}' ';'
   '';
 
+  hardeningDisable = stdenv.lib.optional stdenv.isi686 "stackprotector";
+
   postInstall = ''
     rm -rf "$out/LIB"
     cp -r Singular/LIB "$out"
