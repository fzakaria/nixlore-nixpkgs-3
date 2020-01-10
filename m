From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc: add lib/customisation.nix to auto-generated docs
Date: Fri, 10 Jan 2020 19:52:27 +0000
Message-ID: <77466.patch.65b0cca951d2@nixpkgs.nixlore.dev>
In-Reply-To: <77466@nixpkgs.nixlore.dev>
References: <77466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77466/commits/65b0cca951d233ecc59707a7341e837b49ffdc65
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/lib-function-docs.nix | 3 ++-
 doc/functions/library.xml             | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 5199b949e7b8..0f871ee89937 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -1,6 +1,6 @@
 # Generates the documentation for library functons via nixdoc. To add
 # another library function file to this list, the include list in the
-# file `doc/functions/library.xml` must also be updated.
+# file `../functions/library.xml` must also be updated.
 
 { pkgs ? import ./.. {}, locationsXml }:
 
@@ -21,6 +21,7 @@ with pkgs; stdenv.mkDerivation {
     docgen trivial 'Miscellaneous functions'
     docgen lists 'List manipulation functions'
     docgen debug 'Debugging functions'
+    docgen customisation 'Manipulation of derivation functions'
     docgen options 'NixOS / nixpkgs option handling'
   '';
 }
diff --git a/doc/functions/library.xml b/doc/functions/library.xml
index 6ffb944b5a60..559dcbde215f 100644
--- a/doc/functions/library.xml
+++ b/doc/functions/library.xml
@@ -14,7 +14,7 @@
 
 <!-- These docs are generated via nixdoc. To add another generated
       library function file to this list, the file
-      `lib-function-docs.nix` must also be updated. -->
+      `../doc-support/lib-function-docs.nix` must also be updated. -->
 
  <xi:include href="./library/generated/strings.xml" />
 
@@ -24,5 +24,7 @@
 
  <xi:include href="./library/generated/debug.xml" />
 
+ <xi:include href="./library/generated/customisation.xml" />
+
  <xi:include href="./library/generated/options.xml" />
 </section>
