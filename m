From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/80] perlPackages.PerconaToolkit: migrate to fetchGoModules
Date: Wed, 16 Dec 2026 21:29:48 +0000
Message-ID: <603416.patch.1c6f6ec70530@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/1c6f6ec7053050b4a93550d9240e7906a8587a79
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../perl-modules/Percona-Toolkit/default.nix       | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index d90662bab8f3..605e99fc9c78 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -7,7 +7,7 @@
   IOSocketSSL,
   TermReadKey,
   go,
-  buildGoModule,
+  fetchGoModules,
   git,
 }:
 
@@ -24,13 +24,11 @@ let
     leaveDotGit = true;
   };
 
-  goDeps =
-    (buildGoModule {
-      pname = "Percona-Toolkit go-bindings";
-      inherit src version;
-
-      vendorHash = "sha256-LdUWZdoKVsYcL6DO0U18pHMmF4D+5PwMdlJf416H4hA=";
-    }).goModules;
+  goDeps = fetchGoModules {
+    pname = "Percona-Toolkit go-bindings";
+    inherit src version;
+    hash = "sha256-LdUWZdoKVsYcL6DO0U18pHMmF4D+5PwMdlJf416H4hA=";
+  };
 in
 buildPerlPackage {
   pname = "Percona-Toolkit";
