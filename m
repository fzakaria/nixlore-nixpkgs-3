From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.datalad: fix directory completion on Darwin
Date: Wed, 30 Dec 2026 00:56:31 +0000
Message-ID: <609227.patch.7e012e061bc9@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/7e012e061bc95decd2e9ce4dd2f777c8ac38189e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230005631.P741kixTZyfo30KaMwqlHI7pfpERwHsU1A0czA-5XeA@z>

Skip entries whose metadata cannot be read instead of discarding all completion candidates.
---
 .../datalad/complete-directories.patch         | 18 ++++++++++++++++++
 .../python-modules/datalad/default.nix         |  5 +++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/datalad/complete-directories.patch

diff --git a/pkgs/development/python-modules/datalad/complete-directories.patch b/pkgs/development/python-modules/datalad/complete-directories.patch
new file mode 100644
index 000000000000..0c1e7bb8301b
--- /dev/null
+++ b/pkgs/development/python-modules/datalad/complete-directories.patch
@@ -0,0 +1,18 @@
+--- a/datalad/cli/completers.py
++++ b/datalad/cli/completers.py
+@@ -152,7 +152,14 @@
+     try:
+         with os.scandir(os.path.join(
+                 _get_pwd(parsed_args), os.path.expanduser(dirname))) as it:
+-            names = [e.name for e in it if e.is_dir()]
++            names = []
++            for entry in it:
++                try:
++                    if entry.is_dir():
++                        names.append(entry.name)
++                except OSError:
++                    # Skip entries whose metadata cannot be read
++                    continue
+     except OSError as e:
+         lgr.debug("No directories to complete: %s", CapturedException(e))
+         return []
diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index d58342d3f64c..c67db5486673 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -78,6 +78,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ry8Q5RjzG3QlwJ03btu4JWC5Kvm0kCyxTH+8eyN5Lh8=";
   };
 
+  patches = [
+    # Do not let one unreadable entry hide all other completion candidates
+    ./complete-directories.patch
+  ];
+
   # Remove vendorized versioneer.py
   postPatch = ''
     rm versioneer.py
