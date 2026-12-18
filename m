From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] perlPackages.TaintUtil: Init at 0.08
Date: Fri, 18 Dec 2026 09:18:49 +0000
Message-ID: <604120.patch.91880aa17d2a@nixpkgs.nixlore.dev>
In-Reply-To: <604120@nixpkgs.nixlore.dev>
References: <604120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604120/commits/91880aa17d2aa3b9deedd3b1b721c47c73e6a23a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c09340044282ec993c1f2ddc3b41b74c0ceefd02)
(cherry picked from commit d4445ab81c2022643d22751a49f055c3f4e751ec)
---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c51a2acca458..30ef8975ba9b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -35741,6 +35741,25 @@ with self;
     };
   };
 
+  TaintUtil = buildPerlPackage {
+    pname = "Taint-Util";
+    version = "0.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AV/AVAR/Taint-Util-0.08.tar.gz";
+      hash = "sha256-eAR8ZSN+5MokUb2LRJNtsJo0o5JQA+zPQlW81/3Zdow=";
+    };
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      homepage = "https://metacpan.org/pod/Taint::Util";
+      description = "Test for and flip the taint flag without regex matches or eval";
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
