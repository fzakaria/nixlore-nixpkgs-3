From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.gprof2dot: remove linux platform restriction
Date: Sun, 02 Jun 2019 23:13:18 +0000
Message-ID: <62544.patch.3c79c31280d0@nixpkgs.nixlore.dev>
In-Reply-To: <62544@nixpkgs.nixlore.dev>
References: <62544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62544/commits/3c79c31280d08357cf27c5d6c245a5cf242c8c8b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appears to work on darwin
---
 pkgs/development/python-modules/gprof2dot/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/gprof2dot/default.nix b/pkgs/development/python-modules/gprof2dot/default.nix
index 9f15ddb4f42f..48abf5058dfe 100644
--- a/pkgs/development/python-modules/gprof2dot/default.nix
+++ b/pkgs/development/python-modules/gprof2dot/default.nix
@@ -17,7 +17,6 @@ buildPythonApplication {
     homepage = https://github.com/jrfonseca/gprof2dot;
     description = "Python script to convert the output from many profilers into a dot graph";
     license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
     maintainers = [ maintainers.pmiddend ];
   };
 }
