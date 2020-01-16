From: =?utf-8?q?=C5=81ukasz_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: from 2.24.1 -> to 2.25.0
Date: Thu, 16 Jan 2020 11:55:03 +0000
Message-ID: <77818.patch.37ada7b57049@nixpkgs.nixlore.dev>
In-Reply-To: <77818@nixpkgs.nixlore.dev>
References: <77818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77818/commits/37ada7b57049ef6fe8538e274c2dfa1db0893138
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 7c46d26bf5b3..fdcdbd57230b 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -21,7 +21,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.24.1";
+  version = "2.25.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
 
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "0ql5z31vgl7b785gwrf00m129mg7zi9pa65n12ij3mpxx3f28gvj";
+    sha256 = "0r9j71y797nm5vm9n6d0irg6c7i8478cscs5zj8b8m5i5wbja278";
   };
 
   outputs = [ "out" ];
