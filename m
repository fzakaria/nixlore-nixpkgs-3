From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concat: init
Date: Sun, 18 Jun 2017 17:30:13 +0000
Message-ID: <26699.patch.1e6aa30784c3@nixpkgs.nixlore.dev>
In-Reply-To: <26699@nixpkgs.nixlore.dev>
References: <26699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26699/commits/1e6aa30784c33a07e34b12150ea34f8c7b98afbd
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 4debd9636396..2a0990ef34ba 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -167,4 +167,30 @@ rec {
   # Copy a list of paths to the Nix store.
   copyPathsToStore = builtins.map copyPathToStore;
 
+
+  # Combine a list of derivations using symlinks.  Paths in later derivations
+  # take precedence over earlier ones.
+  #
+  # Example: create wrapper but retain all other files (man pages etc.)
+  #
+  # {
+  #   nixpkgs.config.packageOverrides = super: {
+  #     hello = pkgs.concat "hello" [
+  #       super.hello
+  #       (pkgs.writeDashBin "hello" ''
+  #         echo OMG
+  #         exec ${super.hello}/bin/hello "$@"
+  #       '')
+  #     ];
+  #   };
+  # }
+  #
+  concat = name: xs: runCommand name {} ''
+    mkdir $out
+    ${lib.flip lib.concatMapStrings xs (x: ''
+      cp --remove-destination -vrs ${x}/* $out
+      find $out -type d -exec chmod -v u+rwx {} +
+    '')}
+  '';
+
 }
