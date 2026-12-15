From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] perlPackages.PerconaToolkit: migrate to fetchGoModules
Date: Tue, 15 Dec 2026 01:12:53 +0000
Message-ID: <602594.patch.1c6f6ec70530@nixpkgs.nixlore.dev>
In-Reply-To: <602594@nixpkgs.nixlore.dev>
References: <602594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602594/commits/1c6f6ec7053050b4a93550d9240e7906a8587a79
X-GitHub-Login: ethancedwards8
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
