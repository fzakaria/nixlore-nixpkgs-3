From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] perlPackages.TestTaint: init at 1.08
Date: Fri, 18 Dec 2026 09:18:48 +0000
Message-ID: <604120.patch.76c5a913e12a@nixpkgs.nixlore.dev>
In-Reply-To: <604120@nixpkgs.nixlore.dev>
References: <604120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604120/commits/76c5a913e12ab154d80d48a580e8e124f6643005
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 250317eef3cb55a7bfac58824ef5106ea3d1e322)
(cherry picked from commit bb42afe6692c80666b0b75b77b2317556bad1ed8)
---
 pkgs/top-level/perl-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0fc632993fae..c51a2acca458 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35719,6 +35719,28 @@ with self;
     };
   };
 
+  TestTaint = buildPerlPackage {
+    pname = "Test-Taint";
+    version = "1.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PETDANCE/Test-Taint-1.08.tar.gz";
+      hash = "sha256-XVlNQlc1LJN4UCTGOqCntz2RLOypYRzZdc6DqrAhqX0=";
+    };
+    checkInputs = [
+      TestPod
+      TestPodCoverage
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      description = "Checks for taintedness of variables";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   TestTempDirTiny = buildPerlPackage {
     pname = "Test-TempDir-Tiny";
     version = "0.018";
