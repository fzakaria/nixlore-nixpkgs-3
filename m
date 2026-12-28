From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/63] perlPackages.CGIPSGI: 0.15 -> 0.17
Date: Mon, 28 Dec 2026 03:12:49 +0000
Message-ID: <608321.patch.3891f74cd6e7@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/3891f74cd6e773ccd151d514da8cf49033606d3d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 40bfb770b4ad..8caccaabc197 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4711,13 +4711,14 @@ with self;
     };
   };
 
-  CGIPSGI = buildPerlPackage {
+  CGIPSGI = buildPerlModule {
     pname = "CGI-PSGI";
-    version = "0.15";
+    version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/CGI-PSGI-0.15.tar.gz";
-      hash = "sha256-xQ3LEL+EhqmEO67QMq2J2Hn/L0HJkzQt6tYvlHpZjZE=";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/CGI-PSGI-0.17.tar.gz";
+      hash = "sha256-iGuyhz/Dzfu9E0h8/V9SujtkvhW5mj+z3z55NAgkMcM=";
     };
+    buildInputs = [ ModuleBuildTiny ];
     propagatedBuildInputs = [ CGI ];
     meta = {
       description = "Adapt CGI.pm to the PSGI protocol";
