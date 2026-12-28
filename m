From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/63] perl: vendor File-Path-2.24
Date: Mon, 28 Dec 2026 03:12:41 +0000
Message-ID: <608321.patch.ce9b7516017a@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/ce9b7516017a7871880fa0201c960d6c888241ab
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/interpreters/perl/interpreter.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 7a224116b3bd..a35db9f15110 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -84,7 +84,15 @@ let
 
   # Inject fixed CPAN releases for bundled dual-life distributions until the
   # next perl maintenance release includes them.
-  vendoredPerlDistributions = [ ];
+  vendoredPerlDistributions = [
+    {
+      path = "cpan/File-Path";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/J/JK/JKEENAN/File-Path-2.24.tar.gz";
+        hash = "sha256-YEydEkND3reLzTEa8JedyN2okeBK6wHPzQaQPV72rrc=";
+      };
+    }
+  ];
 
   replaceVendoredPerlDistributions = lib.concatMapStringsSep "\n" (d: ''
     rm -rf ${d.path}
