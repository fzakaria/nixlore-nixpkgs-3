From: "Leo Vasanko" <git@vasanko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.html5tagger: 1.3.0 -> 2.0.0
Date: Mon, 28 Dec 2026 04:31:42 +0000
Message-ID: <608347.patch.944d73fc648e@nixpkgs.nixlore.dev>
In-Reply-To: <608347@nixpkgs.nixlore.dev>
References: <608347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608347/commits/944d73fc648e4f3de97375ac44db6b3889dea811
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sanic-org/html5tagger/releases/tag/v2.0.0
---
 doc/release-notes/rl-2705.section.md           |  2 ++
 .../python-modules/html5tagger/default.nix     | 18 +++++++++++-------
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b1c39165d101..ed92d191b638 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -107,6 +107,8 @@
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
 
+- `python3Packages.html5tagger` updated from 1.3.1 to 2.0.0 which adds templating support replacing the prior experimental feature.
+
 - `gcovr` has been updated from 8.4 to 8.9.
   CLI interface has changed, and coverage files generated before may be rejected.
   See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
diff --git a/pkgs/development/python-modules/html5tagger/default.nix b/pkgs/development/python-modules/html5tagger/default.nix
index da131e015889..2819da8a94f7 100644
--- a/pkgs/development/python-modules/html5tagger/default.nix
+++ b/pkgs/development/python-modules/html5tagger/default.nix
@@ -2,25 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools-scm,
+  hatchling,
+  hatch-vcs,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "html5tagger";
-  version = "1.3.0";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sanic-org";
     repo = "html5tagger";
     rev = "v${version}";
-    hash = "sha256-Or0EizZC9FMjTcbgecDvgGB09KNGyxHreSDojgB7ysg=";
+    hash = "sha256-47TWDM1Sk6kAuNo6Pf9JgTGbkMHq0eeO/we5FEs7Hsw=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
-  # no tests
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "html5tagger" ];
 
