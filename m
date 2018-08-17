From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added a helper function to make a PERL5LIB environment variable for a list of perlPackages and all associated runtime dependencies
Date: Fri, 17 Aug 2018 13:32:02 +0000
Message-ID: <45260.patch.48fa8a30350c@nixpkgs.nixlore.dev>
In-Reply-To: <45260@nixpkgs.nixlore.dev>
References: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260/commits/48fa8a30350cc308ff2584e5f9c23d7fe0dda738
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 48ef2c708474..a4766351cc1d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25,6 +25,14 @@ let self = _self // overrides; _self = with self; {
       checkPhase = "./Build test";
     });
 
+  # Helper function to make a PERL5LIB environment variable for a list of perlPackages and all associated runtime dependencies
+  makePerl5Lib = deps:
+    with stdenv;
+    lib.concatStringsSep ":" [
+      (lib.makePerlPath deps)
+      (lib.concatStringsSep ":" (map (dep: dep + "/lib/perl5/site_perl") (builtins.filter (dep: dep != null) (lib.flatten (map (dep: lib.getOutput "propagatedBuildInputs" dep) deps)))))
+    ]
+  ;
 
   ack = buildPerlPackage rec {
     name = "ack-2.24";
