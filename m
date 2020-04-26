From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux/update-hardened.py: refactor with types
Date: Sun, 26 Apr 2020 03:17:31 +0000
Message-ID: <86034.patch.78c39ef3003c@nixpkgs.nixlore.dev>
In-Reply-To: <86034@nixpkgs.nixlore.dev>
References: <86034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86034/commits/78c39ef3003ccb9ea751250479f8e9eae6582701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/update-hardened.py           | 105 ++++++++++++------
 1 file changed, 68 insertions(+), 37 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-hardened.py b/pkgs/os-specific/linux/kernel/update-hardened.py
index 7f6949653afc..f85ea05c94fb 100755
--- a/pkgs/os-specific/linux/kernel/update-hardened.py
+++ b/pkgs/os-specific/linux/kernel/update-hardened.py
@@ -1,28 +1,36 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i python -p "python3.withPackages (ps: [ps.PyGithub])" git gnupg
+#! nix-shell -i python -p "python38.withPackages (ps: [ps.PyGithub])" git gnupg
 
 # This is automatically called by ./update.sh.
 
+from __future__ import annotations
+
+from typing import Tuple, List, Sequence, Optional, Iterator, Union, Dict, TypedDict
+from dataclasses import dataclass
 import re
 import json
 import sys
-import os.path
-from glob import glob
+import os
+from pathlib import Path
 import subprocess
 from tempfile import TemporaryDirectory
 
 from github import Github
+from github.GitRelease import GitRelease
+
+VersionComponent = Union[int, str]
+Version = List[VersionComponent]
 
-HERE = os.path.dirname(os.path.realpath(__file__))
+HERE = Path(__file__).resolve().parent
 HARDENED_GITHUB_REPO = 'anthraxx/linux-hardened'
-HARDENED_TRUSTED_KEY = os.path.join(HERE, 'anthraxx.asc')
-HARDENED_PATCHES_PATH = os.path.join(HERE, 'hardened-patches.json')
-MIN_KERNEL_VERSION = [4, 14]
+HARDENED_TRUSTED_KEY = HERE / 'anthraxx.asc'
+HARDENED_PATCHES_PATH = HERE / 'hardened-patches.json'
+MIN_KERNEL_VERSION: Version = [4, 14]
 
-def run(*args, **kwargs):
+def run(*args: Union[str, Path]) -> subprocess.CompletedProcess[bytes]:
     try:
         return subprocess.run(
-            args, **kwargs,
+            args,
             check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
         )
     except subprocess.CalledProcessError as err:
@@ -35,14 +43,21 @@ def run(*args, **kwargs):
         )
         sys.exit(1)
 
-def nix_prefetch_url(url):
+def nix_prefetch_url(url: str) -> Tuple[str, Path]:
     output = run('nix-prefetch-url', '--print-path', url).stdout
-    return output.decode('utf-8').strip().split('\n')
+    sha256, path = output.strip().decode('utf-8').split('\n')
+    return sha256, Path(path)
 
-def verify_openpgp_signature(*, name, trusted_key, sig_path, data_path):
+def verify_openpgp_signature(
+        *,
+        name: str,
+        trusted_key: Path,
+        sig_path: Path,
+        data_path: Path
+    ) -> bool:
     with TemporaryDirectory(suffix='.nixpkgs-gnupg-home') as gnupg_home:
         run('gpg', '--homedir', gnupg_home, '--import', trusted_key)
-        keyring = os.path.join(gnupg_home, 'pubring.kbx')
+        keyring = Path(gnupg_home) / 'pubring.kbx'
         try:
             subprocess.run(
                 ('gpgv', '--keyring', keyring, sig_path, data_path),
@@ -57,14 +72,21 @@ def verify_openpgp_signature(*, name, trusted_key, sig_path, data_path):
             print(err.stderr.decode('utf-8'), file=sys.stderr, end='')
             return False
 
-def fetch_patch(*, name, release):
-    def find_asset(filename):
+Patch = TypedDict('Patch', {
+    'name': str,
+    'url': str,
+    'sha256': str,
+})
+
+def fetch_patch(*, name: str, release: GitRelease) -> Optional[Patch]:
+    def find_asset(filename: str) -> str:
         try:
-            return next(
+            it: Iterator[str] = (
                 asset.browser_download_url
                 for asset in release.get_assets()
                 if asset.name == filename
             )
+            return next(it)
         except StopIteration:
             raise KeyError(filename)
 
@@ -87,14 +109,14 @@ def fetch_patch(*, name, release):
     if not sig_ok:
         return None
 
-    return {
-        'name': patch_filename,
-        'url': patch_url,
-        'sha256': sha256,
-    }
+    return Patch(
+        name=patch_filename,
+        url=patch_url,
+        sha256=sha256,
+    )
 
-def parse_version(version_str):
-    version = []
+def parse_version(version_str: str) -> Version:
+    version: Version = []
     for component in version_str.split('.'):
         try:
             version.append(int(component))
@@ -102,17 +124,18 @@ def parse_version(version_str):
             version.append(component)
     return version
 
-def version_string(version):
+def version_string(version: Version) -> str:
     return '.'.join(str(component) for component in version)
 
-def major_kernel_version_key(kernel_version):
+def major_kernel_version_key(kernel_version: Version) -> str:
     return version_string(kernel_version[:-1])
 
-def commit_patches(*, kernel_key, message):
-    with open(HARDENED_PATCHES_PATH + '.new', 'w') as new_patches_file:
+def commit_patches(*, kernel_key: str, message: str) -> None:
+    new_patches_path = HARDENED_PATCHES_PATH.with_suffix('.new')
+    with open(new_patches_path, 'w') as new_patches_file:
         json.dump(patches, new_patches_file, indent=4, sort_keys=True)
         new_patches_file.write('\n')
-    os.rename(HARDENED_PATCHES_PATH + '.new', HARDENED_PATCHES_PATH)
+    os.rename(new_patches_path, HARDENED_PATCHES_PATH)
     message = f'linux/hardened-patches/{kernel_key}: {message}'
     print(message)
     if os.environ.get('COMMIT'):
@@ -122,6 +145,7 @@ def commit_patches(*, kernel_key, message):
         )
 
 # Load the existing patches.
+patches: Dict[str, Patch]
 with open(HARDENED_PATCHES_PATH) as patches_file:
     patches = json.load(patches_file)
 
@@ -136,7 +160,7 @@ kernel_versions = {}
 for filename in os.listdir(HERE):
     filename_match = re.fullmatch(r'linux-(\d+)\.(\d+)\.nix', filename)
     if filename_match:
-        with open(os.path.join(HERE, filename)) as nix_file:
+        with open(HERE / filename) as nix_file:
             for nix_line in nix_file:
                 match = NIX_VERSION_RE.fullmatch(nix_line)
                 if match:
@@ -155,6 +179,11 @@ repo = g.get_repo(HARDENED_GITHUB_REPO)
 
 failures = False
 
+@dataclass
+class ReleaseInfo:
+    version: Version
+    release: GitRelease
+
 # Match each kernel version with the best patch version.
 releases = {}
 for release in repo.get_releases():
@@ -170,10 +199,10 @@ for release in repo.get_releases():
     except KeyError:
         continue
 
-    release_info = {
-        'version': version,
-        'release': release,
-    }
+    release_info = ReleaseInfo(
+        version=version,
+        release=release,
+    )
 
     if kernel_version == packaged_kernel_version:
         releases[kernel_key] = release_info
@@ -183,16 +212,19 @@ for release in repo.get_releases():
         if kernel_version > packaged_kernel_version:
             continue
         elif (kernel_key not in releases or
-                releases[kernel_key]['version'] < version):
+                releases[kernel_key].version < version):
             releases[kernel_key] = release_info
 
 # Update hardened-patches.json for each release.
 for kernel_key, release_info in releases.items():
-    release = release_info['release']
-    version = release_info['version']
+    release = release_info.release
+    version = release_info.version
     version_str = release.tag_name
     name = f'linux-hardened-{version_str}'
 
+    old_version: Optional[Version] = None
+    old_version_str: Optional[str] = None
+    update: bool
     try:
         old_filename = patches[kernel_key]['name']
         old_version_str = (old_filename
@@ -202,7 +234,6 @@ for kernel_key, release_info in releases.items():
         update = old_version < version
     except KeyError:
         update = True
-        old_version = None
 
     if update:
         patch = fetch_patch(name=name, release=release)
