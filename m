From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] simavr: use correct AVR_ROOT
Date: Tue, 24 May 2016 21:37:55 +0000
Message-ID: <15681.patch.649ce5f6f7eb@nixpkgs.nixlore.dev>
In-Reply-To: <15681@nixpkgs.nixlore.dev>
References: <15681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15681/commits/649ce5f6f7ebc11139e98fff5f081b8f14d07d05
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/simavr/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index 5b18992a2a5b..fb0c668801db 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -15,11 +15,9 @@ stdenv.mkDerivation rec {
     cd simavr-$version
   '';
 
-  buildFlags = "LINUX_AVR_ROOTS=${avrgcclibc} SIMAVR_VERSION=${version}";
+  buildFlags = "AVR_ROOT=${avrgcclibc}/avr SIMAVR_VERSION=${version}";
   installFlags = buildFlags + " DESTDIR=$(out)";
 
-  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
-
   buildInputs = [ makeWrapper which git avrgcclibc libelf pkgconfig freeglut mesa ];
 
   sourceRoot = ".";
