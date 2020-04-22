From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git: 2.25.3 -> 2.25.4 (security, CVE-2020-11008)
Date: Wed, 22 Apr 2020 15:45:27 +0000
Message-ID: <85785.patch.961dbb2e6f1c@nixpkgs.nixlore.dev>
In-Reply-To: <85785@nixpkgs.nixlore.dev>
References: <85785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85785/commits/961dbb2e6f1c8ffd02d38286cb5c72b33a1dda0c
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://raw.githubusercontent.com/git/git/master/Documentation/RelNotes/2.17.5.txt
---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index c935ba2b8ff1..d7d9f5b34d4c 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -21,7 +21,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.25.3";
+  version = "2.25.4";
   svn = subversionClient.override { perlBindings = perlSupport; };
 
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "0yvr97cl0dvj3fwblq1mb0cp97v8hrn9l98p8b1jx8815mbsnz9h";
+    sha256 = "11am6s46wmn1yll5614smjhzlghbqq6gysgcs64igjr9y5wzpdxq";
   };
 
   outputs = [ "out" ];
