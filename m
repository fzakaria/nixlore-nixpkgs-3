From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: ensure directories of linkFarm links exist
Date: Sat, 25 Aug 2018 16:05:16 +0000
Message-ID: <45628.patch.7e10aa5511c2@nixpkgs.nixlore.dev>
In-Reply-To: <45628@nixpkgs.nixlore.dev>
References: <45628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45628/commits/7e10aa5511c2c25224df36f5fc2a86b298f1747f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason `linkFarm` can't be used for symlinks in
subdirectories, except that currently it doesn't ensure the directory
of the link exists. This backwards-compatible change expands the utility
of the function.
---
 pkgs/build-support/trivial-builders.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f9816b2d0d7c..d2acc2679afa 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -145,7 +145,10 @@ rec {
   # entries is a list of attribute sets like { name = "name" ; path = "/nix/store/..."; }
   linkFarm = name: entries: runCommand name { preferLocalBuild = true; }
     ("mkdir -p $out; cd $out; \n" +
-      (lib.concatMapStrings (x: "ln -s '${x.path}' '${x.name}';\n") entries));
+      (lib.concatMapStrings (x: ''
+        mkdir -p "$(dirname '${x.name}')"
+        ln -s '${x.path}' '${x.name}'
+      '') entries));
 
 
   # Print an error message if the file with the specified name and
