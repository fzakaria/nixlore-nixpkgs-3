From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/stdenv: Split out extra functions from core functions
Date: Mon, 20 Jul 2026 09:50:13 +0000
Message-ID: <543787.patch.c6cd5d856a0d@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787/commits/c6cd5d856a0d6da0a9693db38f93cb8b8b424a5b
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the former are not part of the standard build environment by
default. They require explicit opt-in by the used who must declare their
derivations as dependencies first. This wasn't previously shown and
easily caused confusion where a function that's supposed to exist does
in fact not exist.
---
 doc/redirects.json           |  3 +++
 doc/stdenv/stdenv.chapter.md | 41 ++++++++++++++++++++++++++++++------
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 10d3425619b2..aff41d9adb22 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1032,6 +1032,9 @@
   "ssec-cosmic-settings-fallback": [
     "index.html#ssec-cosmic-settings-fallback"
   ],
+  "ssec-extra-functions": [
+    "index.html#ssec-extra-functions"
+  ],
   "ssec-stdenv-dependencies": [
     "index.html#ssec-stdenv-dependencies"
   ],
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 99fa0127c055..03eaa1be8386 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1882,8 +1882,21 @@ distPhase
 ```
 
 
+## Extra shell functions and utilities {#ssec-extra-functions}
+
+The following functions aren't part of the standard environment directly, but can be accessed by including them as dependencies when calling `mkDerivation`.
+
+
 ### `makeWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeWrapper}
 
+To use this function, include the `makeWrapper` dependency like so:
+
+```nix
+stdenv.mkDerivation {
+  nativeBuildInputs = [ pkgs.makeWrapper ];
+}
+```
+
 Constructs a wrapper for a program with various possible arguments. It is defined as part of 2 setup-hooks named `makeWrapper` and `makeBinaryWrapper` that implement the same bash functions. Hence, to use it you have to add `makeWrapper` to your `nativeBuildInputs`. Here's an example usage:
 
 ```bash
@@ -1920,8 +1933,30 @@ Using the `makeBinaryWrapper` implementation is usually preferred, as it creates
 However, `makeWrapper` is more flexible and implements more arguments.
 Use `makeWrapper` if you need the wrapper to use shell features (e.g. look up environment variables) at runtime.
 
+### `wrapProgram` \<executable\> \<makeWrapperArgs\> {#fun-wrapProgram}
+
+To use this function, include the `makeWrapper` dependency like so:
+
+```nix
+stdenv.mkDerivation {
+  nativeBuildInputs = [ pkgs.makeWrapper ];
+}
+```
+
+Convenience function for `makeWrapper` that replaces `<executable>` with a wrapper that executes the original program. It takes all the same arguments as `makeWrapper`, except for `--inherit-argv0` (used by the `makeBinaryWrapper` implementation) and `--argv0` (used by both `makeWrapper` and `makeBinaryWrapper` wrapper implementations).
+
+If you will apply it multiple times, it will overwrite the wrapper file and you will end up with double wrapping, which should be avoided.
+
 ### `remove-references-to -t` \<storepath\> [ `-t` \<storepath\> ... ] \<file\> ... {#fun-remove-references-to}
 
+To use this function, include the `removeReferencesTo` dependency like so:
+
+```nix
+stdenv.mkDerivation {
+  nativeBuildInputs = [ pkgs.removeReferencesTo ];
+}
+```
+
 Removes the references of the specified files to the specified store files. This is done without changing the size of the file by replacing the hash by `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`, and should work on compiled executables. This is meant to be used to remove the dependency of the output on inputs that are known to be unnecessary at runtime. Of course, reckless usage will break the patched programs.
 To use this, add `removeReferencesTo` to `nativeBuildInputs`.
 
@@ -1935,12 +1970,6 @@ Example removing all references to the compiler in the output:
 }
 ```
 
-### `wrapProgram` \<executable\> \<makeWrapperArgs\> {#fun-wrapProgram}
-
-Convenience function for `makeWrapper` that replaces `<executable>` with a wrapper that executes the original program. It takes all the same arguments as `makeWrapper`, except for `--inherit-argv0` (used by the `makeBinaryWrapper` implementation) and `--argv0` (used by both `makeWrapper` and `makeBinaryWrapper` wrapper implementations).
-
-If you will apply it multiple times, it will overwrite the wrapper file and you will end up with double wrapping, which should be avoided.
-
 ## Package setup hooks {#ssec-setup-hooks}
 
 Nix itself considers a build-time dependency as merely something that should previously be built and accessible at build time—packages themselves are on their own to perform any additional setup. In most cases, that is fine, and the downstream derivation can deal with its own dependencies. But for a few common tasks, that would result in almost every package doing the same sort of setup work—depending not on the package itself, but entirely on which dependencies were used.
