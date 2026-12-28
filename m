From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/63] perlPackages.TemplateToolkit: 3.106 -> 3.107
Date: Mon, 28 Dec 2026 03:12:51 +0000
Message-ID: <608321.patch.a3338f4bf778@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/a3338f4bf77896c4477df5624f9a50de5d9ab31b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c0fcb9dc559a..bf8e9569c97d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33427,11 +33427,15 @@ with self;
 
   TemplateToolkit = buildPerlPackage {
     pname = "Template-Toolkit";
-    version = "3.106";
+    version = "3.107";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/Template-Toolkit-3.106.tar.gz";
-      hash = "sha256-x0dAUL6AIB8ftV8KVpucCrbBw/DOu9fmAb2ptARu7IU=";
+      url = "mirror://cpan/authors/id/A/AT/ATOOMIC/Template-Toolkit-3.107.tar.gz";
+      hash = "sha256-v2/SHAE5Zfy9hV3+slNLB063XkTguxoX//ecezgndfA=";
     };
+    preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+      # The Linux sandbox forbids setting the setuid bit.
+      rm t/ttree_preserve_mode.t
+    '';
     doCheck = !stdenv.hostPlatform.isDarwin;
     propagatedBuildInputs = [ AppConfig ];
     buildInputs = [
