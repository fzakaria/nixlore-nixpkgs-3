From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonMetadataCheckHook: list installed module on failure
Date: Sun, 27 Dec 2026 19:26:38 +0000
Message-ID: <608179.patch.cc4c4d3d77c3@nixpkgs.nixlore.dev>
In-Reply-To: <608179@nixpkgs.nixlore.dev>
References: <608179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608179/commits/cc4c4d3d77c30a06ca59aa88146d27e5557df69e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hooks/python-metadata-check-hook-retrieve.py   | 14 +++++++++++++-
 .../python/hooks/python-metadata-check-hook.sh     |  3 ++-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-retrieve.py b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-retrieve.py
index 4d4f5198eeb1..c29011c73979 100644
--- a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-retrieve.py
+++ b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-retrieve.py
@@ -1,12 +1,24 @@
-from importlib.metadata import PackageNotFoundError, version
+from importlib.metadata import PackageNotFoundError, distributions, version
 from sys import argv, exit, stderr
 
 
 pname = argv[1]
+sitePackages = argv[2]
+
 try:
     print(version(pname))
 except PackageNotFoundError as e:
     print(e, file=stderr)
+    installed = sorted(
+        (dist.metadata.get("Name") or "<unnamed>", dist.version)
+        for dist in distributions(path=[sitePackages])
+    )
+
+    if installed:
+        print("The following distributions were installed instead:", file=stderr)
+        for name, dist_version in installed:
+            print(f"  {name} {dist_version}", file=stderr)
+
     print("This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.", file=stderr)
     print("Use the normalized name for the derivation's pname and its attribute name in python3Packages.", file=stderr)
     print("See https://packaging.python.org/en/latest/specifications/name-normalization/.", file=stderr)
diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
index a328f319b00c..50fa484ca0ca 100644
--- a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
@@ -19,7 +19,8 @@ pythonMetadataCheckPhase() {
   # `python -P` avoids picking up egg-info dirs in $PWD
   local metadataVersion
   metadataVersion="$(PYTHONPATH="$pythonMetadataCheckOutput/@pythonSitePackages@:$PYTHONPATH" \
-    @pythonInterpreter@ -P @retrieveMetadata@ "$derivationPname")"
+    @pythonInterpreter@ -P @retrieveMetadata@ \
+    "$derivationPname" "$pythonMetadataCheckOutput/@pythonSitePackages@")"
 
   @pythonWithPackaging@ @compareMetadata@ "$derivationPname" "$derivationVersion" "$metadataVersion"
 }
