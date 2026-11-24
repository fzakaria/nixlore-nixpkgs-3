From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] pkgs/python/mk-python-derivation: put python in constant list
Date: Tue, 24 Nov 2026 19:50:38 +0000
Message-ID: <592689.patch.00afb2aac21b@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/00afb2aac21b33f2a1487672e57df0f7fe24f287
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix    | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 6a3048c13c8b..02ae7d2ba13f 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -113,6 +113,9 @@ let
     ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, flit, ...)?
     pythonRemoveTestsDirHook
   ];
+  repropagatedPython = [
+    python
+  ];
   catchConflictHooks = [
     pythonCatchConflictsHook
   ];
@@ -415,12 +418,10 @@ lib.extendMkDerivation {
         validatePythonMatches "propagatedBuildInputs" (
           propagatedBuildInputs ++ getFinalPassthru "dependencies"
         )
-        ++ [
-          # we propagate python even for packages transformed with 'toPythonApplication'
-          # this pollutes the PATH but avoids rebuilds
-          # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
-          python
-        ];
+        # we propagate python even for packages transformed with 'toPythonApplication'
+        # this pollutes the PATH but avoids rebuilds
+        # see https://github.com/NixOS/nixpkgs/issues/170887 for more context
+        ++ repropagatedPython;
 
       __structuredAttrs =
         if attrs.__structuredAttrs or false then
