From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] rust-analyzer: 2020-03-09 -> 2020-03-16 vscode-extensions.rust-analyzer: 2020-03-09 -> 2020-03-16
Date: Mon, 16 Dec 2019 20:55:14 +0000
Message-ID: <75794.patch.961bfa55cb83@nixpkgs.nixlore.dev>
In-Reply-To: <75794@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794/commits/961bfa55cb83a0d6bac75f18d7b4165bc22d8117
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/rust/rust-analyzer/default.nix |  6 +++---
 .../rust-analyzer/node-packages.nix                  | 12 ++++++------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index 627184e7b23f..8c7348b6a3f3 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -2,10 +2,10 @@
 
 {
   rust-analyzer-unwrapped = callPackage ./generic.nix rec {
-    rev = "2020-03-09";
+    rev = "2020-03-16";
     version = "unstable-${rev}";
-    sha256 = "1m97sinfyg43p3crhbjrsgf64bn5pyj7m96ikvznps80w8dnsv5n";
-    cargoSha256 = "0rxmyv8va4za0aghwk9765qn4xwd03nnry83mrkjidw0ripka5sf";
+    sha256 = "0h1dpf9jcdf15qvqmq10giiqmcwdnhw3r8jr26jyh8sk0331i3am";
+    cargoSha256 = "1a6gyankb6jxrz8k8cwpdiaq9m5m4ca7rfcpdm0a2qz7z9nm7k34";
   };
 
   rust-analyzer = callPackage ./wrapper.nix {} {
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/node-packages.nix b/pkgs/misc/vscode-extensions/rust-analyzer/node-packages.nix
index fa5a2839c286..e5f301e9cd33 100644
--- a/pkgs/misc/vscode-extensions/rust-analyzer/node-packages.nix
+++ b/pkgs/misc/vscode-extensions/rust-analyzer/node-packages.nix
@@ -103,13 +103,13 @@ let
         sha512 = "auApPaJf3NPfe18hSoJkp8EbZzer2ISk7o8mCC3M9he/a04+gbMF97NkpD2S8riMGvm4BMRI59/SZQSaLTKpsQ==";
       };
     };
-    "@types/vscode-1.42.0" = {
+    "@types/vscode-1.43.0" = {
       name = "_at_types_slash_vscode";
       packageName = "@types/vscode";
-      version = "1.42.0";
+      version = "1.43.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/vscode/-/vscode-1.42.0.tgz";
-        sha512 = "ds6TceMsh77Fs0Mq0Vap6Y72JbGWB8Bay4DrnJlf5d9ui2RSe1wis13oQm+XhguOeH1HUfLGzaDAoupTUtgabw==";
+        url = "https://registry.npmjs.org/@types/vscode/-/vscode-1.43.0.tgz";
+        sha512 = "kIaR9qzd80rJOxePKpCB/mdy00mz8Apt2QA5Y6rdrKFn13QNFNeP3Hzmsf37Bwh/3cS7QjtAeGSK7wSqAU0sYQ==";
       };
     };
     "@typescript-eslint/eslint-plugin-2.22.0" = {
@@ -1889,7 +1889,7 @@ let
   args = {
     name = "rust-analyzer";
     packageName = "rust-analyzer";
-    version = "0.2.20200211-dev";
+    version = "0.2.20200309-nightly";
 
     dependencies = [
       sources."@babel/code-frame-7.8.3"
@@ -1907,7 +1907,7 @@ let
       sources."@types/node-12.12.29"
       sources."@types/node-fetch-2.5.5"
       sources."@types/resolve-0.0.8"
-      sources."@types/vscode-1.42.0"
+      sources."@types/vscode-1.43.0"
       sources."@typescript-eslint/eslint-plugin-2.22.0"
       sources."@typescript-eslint/experimental-utils-2.22.0"
       sources."@typescript-eslint/parser-2.22.0"
