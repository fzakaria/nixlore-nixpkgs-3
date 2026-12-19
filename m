From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmime: remove unused libgcrypt dependency
Date: Sat, 19 Dec 2026 15:02:45 +0000
Message-ID: <604692.patch.931e004d3b3f@nixpkgs.nixlore.dev>
In-Reply-To: <604692@nixpkgs.nixlore.dev>
References: <604692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604692/commits/931e004d3b3f97651a1b6da08737a6b783c9f8df
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmime/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vm/vmime/package.nix b/pkgs/by-name/vm/vmime/package.nix
index 238e8bc41ee9..5c0e36fe8ff9 100644
--- a/pkgs/by-name/vm/vmime/package.nix
+++ b/pkgs/by-name/vm/vmime/package.nix
@@ -8,7 +8,6 @@
   cmake,
   zlib,
   libtasn1,
-  libgcrypt,
   gtk3,
   # this will not work on non-nixos systems
   sendmailPath ? "/run/wrappers/bin/sendmail",
@@ -31,7 +30,6 @@ stdenv.mkDerivation {
     gnutls
     zlib
     libtasn1
-    libgcrypt
     gtk3
   ];
   nativeBuildInputs = [
