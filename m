From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-of-theseus: use custom update script
Date: Sat, 02 Jan 2027 05:17:52 +0000
Message-ID: <610439.patch.efba20ec3e2c@nixpkgs.nixlore.dev>
In-Reply-To: <610439@nixpkgs.nixlore.dev>
References: <610439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610439/commits/efba20ec3e2c3cfa055aa4def841ababdcdd86ce
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should prevent an outdated version from being selected
and is necessary since upstream stopped tagging releases.
---
 pkgs/by-name/gi/git-of-theseus/package.nix | 47 +++++++++++++++++++++-
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
index 685f78c6bd67..c337bfe03fd7 100644
--- a/pkgs/by-name/gi/git-of-theseus/package.nix
+++ b/pkgs/by-name/gi/git-of-theseus/package.nix
@@ -1,16 +1,25 @@
 {
+  common-updater-scripts,
+  git,
+  gnugrep,
+  gnused,
   python3Packages,
   fetchFromGitHub,
   lib,
+  writeShellApplication,
 }:
+let
+  githubOwner = "erikbern";
+  githubRepo = "git-of-theseus";
+in
 python3Packages.buildPythonApplication {
   pname = "git-of-theseus";
   version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "erikbern";
-    repo = "git-of-theseus";
+    owner = githubOwner;
+    repo = githubRepo;
     rev = "961bda027ffa9fcd8bbe99d5b8809cc0eaa86464";
     hash = "sha256-FZXLJbximJWrDyuRril6whlOYWppGLns3k8sDNRmOuI=";
   };
@@ -35,6 +44,40 @@ python3Packages.buildPythonApplication {
   # No version flag, no python tests
   doCheck = false;
 
+  # https://github.com/erikbern/git-of-theseus/issues/80
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "git-of-theseus-updater";
+    runtimeInputs = [
+      common-updater-scripts
+      git
+      gnugrep
+      gnused
+    ];
+    text = ''
+      # clone source repository into temporary location
+      repository="$(mktemp -d)"
+      trap 'rm -rf $repository' EXIT
+      git clone --sparse --single-branch --no-tags --quiet "https://github.com/${githubOwner}/${githubRepo}.git" "$repository"
+
+      # find latest commit which changes the version in setup.py
+      if [[ "$(grep -c version= "$repository/setup.py")" != "1" ]]
+      then
+        echo "Error: failed to determine the line containing the version"
+        exit 1
+      fi
+      version_line_number="$(grep -n --max-count=1 version= "$repository/setup.py" | cut -f1 -d:)"
+      version="$(sed -n "''${version_line_number}s/^.*version=\"\([^\"]*\)\".*$/\1/p" "$repository/setup.py")"
+      version_rev="$(
+        git -C "$repository" blame --first-parent -p "-L$version_line_number,$version_line_number" "$repository/setup.py" \
+        | head -n 1 \
+        | cut -f1 -d ' '
+      )"
+
+      # perform update
+      update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" --rev="$version_rev"
+    '';
+  });
+
   meta = {
     description = "Analyze how a Git repo grows over time";
     homepage = "https://github.com/erikbern/git-of-theseus";
