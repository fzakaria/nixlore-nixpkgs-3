From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: cross compilation requires build gcc
Date: Mon, 17 Dec 2018 15:14:27 +0000
Message-ID: <52442.patch.f33372f8bc53@nixpkgs.nixlore.dev>
In-Reply-To: <52442@nixpkgs.nixlore.dev>
References: <52442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52442/commits/f33372f8bc531bf206f3db2ac4218247f4363466
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index fa4bb3475938..1f696f872fca 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional pythonSupport python3
     ++ stdenv.lib.optional doCheck dejagnu;
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
