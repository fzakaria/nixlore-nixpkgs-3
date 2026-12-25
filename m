From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-nml: fix broken build
Date: Fri, 25 Dec 2026 05:16:59 +0000
Message-ID: <607127.patch.5cd79628255d@nixpkgs.nixlore.dev>
In-Reply-To: <607127@nixpkgs.nixlore.dev>
References: <607127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607127/commits/5cd79628255d08650ec237b6af1405f2c83d6588
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #586294 now enforces the metadata check for python applications and
`openttd-nml` fails the checks. The following updates have been made to
fix the broken build.

- Update `pname` from `openttd-nml` to `nml`, which matches the upstream
`setup.py` file and matches the current `nixpkgs` contributing guidance.

- Patch the `setup.py` file to ensure that the correct `NML_VERSION` is
set. Presently it depends on `git` being present with a `.git` folder,
and because it is not the version defaults to the incorrect value of
`0.0.0`.
---
 pkgs/by-name/op/openttd-nml/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openttd-nml/package.nix b/pkgs/by-name/op/openttd-nml/package.nix
index b614f309f622..ee08d62f0495 100644
--- a/pkgs/by-name/op/openttd-nml/package.nix
+++ b/pkgs/by-name/op/openttd-nml/package.nix
@@ -6,7 +6,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "openttd-nml";
+  pname = "nml";
   version = "0.9.0";
   pyproject = true;
 
@@ -27,6 +27,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Ply's source code is vendored.
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools", "ply"' '"setuptools"'
+
+    # The setup.py script depends on Git information being present, which is
+    # stripped, to obtain the source version.
+    substituteInPlace setup.py \
+      --replace-fail 'version=NML_VERSION' 'version="${finalAttrs.version}"'
   '';
 
   dependencies = [
