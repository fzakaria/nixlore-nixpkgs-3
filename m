From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] percona-xtrabackup: fix build with gcc7
Date: Thu, 12 Jul 2018 13:33:16 +0000
Message-ID: <43413.patch.e40a09e3ace4@nixpkgs.nixlore.dev>
In-Reply-To: <43413@nixpkgs.nixlore.dev>
References: <43413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43413/commits/e40a09e3ace41320ae49ea8109121385e7fb2659
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/percona-xtrabackup/default.nix | 1 +
 pkgs/top-level/all-packages.nix                  | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/default.nix b/pkgs/tools/backup/percona-xtrabackup/default.nix
index a1c53dcd97f8..712d0af29a95 100644
--- a/pkgs/tools/backup/percona-xtrabackup/default.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     "-DWITH_SSL=system"
     "-DWITH_ZLIB=system"
     "-DWITH_MAN_PAGES=OFF"
+    "-DCMAKE_CXX_FLAGS=-std=gnu++03"
   ];
 
   postInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74cdc46ff57f..a52db70835ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4364,7 +4364,6 @@ with pkgs;
   pepper = callPackage ../tools/admin/salt/pepper { };
 
   percona-xtrabackup = callPackage ../tools/backup/percona-xtrabackup {
-    stdenv = overrideCC stdenv gcc5;
     boost = boost159;
   };
 
