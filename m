From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/63] perlPackages.MIMELite: 3.033 -> 3.039
Date: Mon, 28 Dec 2026 03:12:48 +0000
Message-ID: <608321.patch.3ce151276a99@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/3ce151276a994b6b0f21c3c2d169eff4e6a74acf
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 12592f905c41..afd486b5441d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21964,12 +21964,15 @@ with self;
 
   MIMELite = buildPerlPackage {
     pname = "MIME-Lite";
-    version = "3.033";
+    version = "3.039";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MIME-Lite-3.033.tar.gz";
-      hash = "sha256-eKJ58dLiQlUcNH75ehP8Z1dmYCy4TCqAxWlAD082i6s=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MIME-Lite-3.039.tar.gz";
+      hash = "sha256-jsIWU+ivCcJDJTWrS7AvP/4eRr90UQPhte5TD+JDtd0=";
     };
-    propagatedBuildInputs = [ EmailDateFormat ];
+    propagatedBuildInputs = [
+      CryptSysRandom
+      EmailDateFormat
+    ];
     meta = {
       description = "Low-calorie MIME generator (DEPRECATED)";
       license = with lib.licenses; [
