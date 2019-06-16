From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.CatalystPluginSmartURI: init at 0.041
Date: Sun, 16 Jun 2019 18:06:21 +0000
Message-ID: <63230.patch.13ca2089bc4e@nixpkgs.nixlore.dev>
In-Reply-To: <63230@nixpkgs.nixlore.dev>
References: <63230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63230/commits/13ca2089bc4e0f6799db6b13a1462cbf008e2949
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4424727ec6b6..7a86ecd4dffb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1669,6 +1669,21 @@ let
     };
   };
 
+  CatalystPluginSmartURI = buildPerlPackage rec {
+    pname = "Catalyst-Plugin-SmartURI";
+    version = "0.041";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RK/RKITOVER/${pname}-${version}.tar.gz";
+      sha256 = "0msz3w2vfdb5w4ixi5llq66xlhm0181gjz9xj8yj0lalk232326b";
+    };
+    checkInputs = [ TestWarnings TimeOut ];
+    propagatedBuildInputs = [ URISmartURI CatalystRuntime ClassC3Componentised ClassLoad Moose ScalarListUtils namespaceclean ];
+    meta = {
+      description = "File storage backend for session data";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   CatalystPluginStackTrace = buildPerlPackage {
     pname = "Catalyst-Plugin-StackTrace";
     version = "0.12";
