From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] perlPackages.AuthCAS: init at 1.7
Date: Fri, 18 Dec 2026 09:18:52 +0000
Message-ID: <604120.patch.6be2f0a78e00@nixpkgs.nixlore.dev>
In-Reply-To: <604120@nixpkgs.nixlore.dev>
References: <604120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604120/commits/6be2f0a78e00f93834c412edb7fec36b19931e22
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1be2a659747ff32b346798a6c47893bfa560c0c0)
(cherry picked from commit ef1f346731b23a371e25bf9341346607b002e2b7)
---
 pkgs/top-level/perl-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 95a528e784bc..6adfdc702ae2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1523,6 +1523,33 @@ with self;
     };
   };
 
+  AuthCAS = buildPerlPackage {
+    pname = "AuthCAS";
+    version = "1.7";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/O/OS/OSALAUN/AuthCAS-1.7.tar.gz";
+      hash = "sha256-IiLrh2ZCk5I45z0X9UIRFhc78/y8TTqPnMVSCw8qL1c=";
+    };
+    propagatedBuildInputs = [
+      IOSocketSSL
+      LWP
+    ];
+    checkInputs = [
+      TestPod
+      TestPodCoverage
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      homepage = "https://sourcesup.renater.fr/projects/perlcas/";
+      description = "Client library for JA-SIG CAS 2.0 authentication server";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   ArchiveLibarchive = buildPerlPackage {
     pname = "Archive-Libarchive";
     version = "0.09";
