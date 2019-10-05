From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pacman: use runtimeShell as the scriptlet shell
Date: Sat, 05 Oct 2019 11:02:38 +0000
Message-ID: <70451.patch.6208273727c2@nixpkgs.nixlore.dev>
In-Reply-To: <70451@nixpkgs.nixlore.dev>
References: <70451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70451/commits/6208273727c27a6bd5111fedc48535bc2d9eb47b
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/pacman/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
index 81e8152769b7..b81c833063d6 100644
--- a/pkgs/tools/package-management/pacman/default.nix
+++ b/pkgs/tools/package-management/pacman/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchurl, autoreconfHook, pkgconfig, perl, libarchive, openssl,
-zlib, bzip2, lzma }:
+zlib, bzip2, lzma, runtimeShell }:
 
 stdenv.mkDerivation rec {
   pname = "pacman";
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
     "--disable-doc"
 
     "--localstatedir=/var"
+    "--with-scriptlet-shell=${runtimeShell}"
   ];
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
