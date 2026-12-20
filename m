From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver/options-doc-regression: make test less expensive
Date: Sun, 20 Dec 2026 14:21:52 +0000
Message-ID: <605077.patch.13da85a476e0@nixpkgs.nixlore.dev>
In-Reply-To: <605077@nixpkgs.nixlore.dev>
References: <605077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605077/commits/13da85a476e0563a254311bad8bf65c4e4078f68
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `nixosTests.nixos-test-driver.options-doc-regression` on this
commit's parent would greet you with

    these 1741 paths will be fetched (11803.01 MiB download, 42553.70 MiB unpacked):

Having a 500GB SSD only, this is super annoying when testing test-driver
changes.

This can be fixed easily by removing all store references from $toplevel. Thus,
the output-path doesn't depend on the full build-closure of the NixOS
system we evaluate.

The purpose of this test is to only make sure that the
derivation evaluates, so echoing $toplevel, stripped of all references,
is equivalent.

The commit introducing this[1] claimed this fixes an eval-error on
`pythonTestDriverPackage` not having a defaultText. And in fact,
commenting this part out with

    diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
    index 2cdbb72bc5fe..d3c9ab57db8e 100644
    --- a/nixos/lib/testing/driver.nix
    +++ b/nixos/lib/testing/driver.nix
    @@ -126,7 +126,7 @@ in
           description = "Package containing the python NixOS test driver implementation";
           type = types.package;
           default = hostPkgs.nixos-test-driver;
    -      defaultText = literalExpression "hostPkgs.nixos-test-driver";
    +      #defaultText = literalExpression "hostPkgs.nixos-test-driver";
           readOnly = true;
         };

Makes the test fail to evaluate with

    error: The option `hostPkgs' was accessed but has no value defined. Try setting the option.

[1] 8e5d6f456d2de3f48d4dedbb85e93e1231a43813
---
 .../nixos-test-driver/options-doc-regression.nix      | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/options-doc-regression.nix b/nixos/tests/nixos-test-driver/options-doc-regression.nix
index 10d985fbf138..2f2ccbd0d413 100644
--- a/nixos/tests/nixos-test-driver/options-doc-regression.nix
+++ b/nixos/tests/nixos-test-driver/options-doc-regression.nix
@@ -48,10 +48,7 @@ let
     ];
   };
 in
-pkgs.runCommand "nixos-test-driver-options-doc-regression"
-  {
-    toplevel = nixos.config.system.build.toplevel.drvPath;
-  }
-  ''
-    echo "$toplevel" > $out
-  ''
+pkgs.runCommand "nixos-test-driver-options-doc-regression" { } ''
+  echo "${builtins.unsafeDiscardStringContext nixos.config.system.build.toplevel.drvPath}"
+  touch $out
+''
