From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/61] postgresqlPackages: expose a set containing all postgresqlPackages sets, for testing
Date: Tue, 10 Apr 2018 18:24:12 +0000
Message-ID: <38698.patch.a022a958038b@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/a022a958038b8edce50343b7a66fecdd69039176
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Occasionally, it may be useful to enumerate _all_ supported package
sets, for example, in the NixOS tests. This refactoring supports that
while keeping the level of redundancy the same, for the most part.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/packages.nix | 37 +++++++++++++++---------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 75da52a0eeb5..431840c69c5e 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -101,19 +101,28 @@ let
         tsearch_extras = callPackage ./ext/tsearch_extras.nix { };
       };
     in self;
+
+    allPostgresqlPackages = with postgresqlPackages; {
+      postgresql93Packages = makePackageSet postgresql93;
+      postgresql94Packages = makePackageSet postgresql94;
+      postgresql95Packages = makePackageSet postgresql95;
+      postgresql96Packages = makePackageSet postgresql96;
+      postgresql10Packages = makePackageSet postgresql10;
+      postgresql11Packages = makePackageSet postgresql11;
+    };
 in
-with postgresqlPackages; {
-  postgresql93Packages = makePackageSet postgresql93;
-  postgresql94Packages = makePackageSet postgresql94;
-  postgresql95Packages = makePackageSet postgresql95;
-  postgresql96Packages = makePackageSet postgresql96;
-  postgresql10Packages = makePackageSet postgresql10;
-  postgresql11Packages = makePackageSet postgresql11;
-
-  # HEADS UP: do NOT export this from the top level of all-packages.nix!
-  # it is only used by the NixOS module for PostgreSQL in order to reduce
-  # some of the duplicated logic needed for withPackages. this should
-  # _only_ be used by postgresql.nix, and nothing more. Do not taunt
-  # Happy Fun Ball.
+{
+  # HEADS UP: do NOT export this from the top level of all-packages.nix!  it is
+  # only used by the NixOS module for PostgreSQL in order to reduce some of the
+  # duplicated logic needed for withPackages. this should _only_ be used by
+  # postgresql.nix, and nothing more. Do not taunt Happy Fun Ball.
   inherit withPackages;
-}
+
+  # This expression is useful primarily for NixOS tests: they run the basic
+  # tests with every version of PostgreSQL available, so they use this in order
+  # to enumerate them. It should also not be exported from all-packages.nix.
+  inherit allPostgresqlPackages;
+
+  # Finally, include all of the package sets directly as well, so they can
+  # be exposed in all-packages.nix
+} // allPostgresqlPackages
