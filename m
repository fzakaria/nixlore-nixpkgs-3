From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/88] blivet: Remove all imports of pyanaconda
Date: Sun, 25 Dec 2016 06:11:14 +0000
Message-ID: <21403.patch.69149f31222d@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/69149f31222df5331c0ac8ac8914c0961f19708a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already had stubs for some pyanaconda imports so far, but some
functionality like enable_installer_mode() inherently depends on it, so
let's remove enable_installer_mode().

Another occurence of pyanaconda import is in storage_initialize():

  from pyanaconda.flags import flags as anaconda_flags
  flags.update_from_anaconda_flags(anaconda_flags)

This is an installer-specific function which should also be quite tied
to pyanaconda, but instead of removing this function altogether, we just
remove the import, because it only appends certain flags from the
pyanaconda module.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/python-modules/blivet/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 26b1886e4c3e..2d7a791e27ee 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -36,6 +36,14 @@ buildPythonPackage rec {
     CLEARPART_TYPE_LIST = 3
     EOF
 
+    # enable_installer_mode() imports lots of pyanaconda modules
+    sed -i -e '/^def enable_installer_mode(/,/^[^ ]/ {
+      /^\( \|$\|def enable_installer_mode(\)/d
+    }' blivet/__init__.py
+
+    # Remove another import of pyanaconda
+    sed -i -e '/anaconda_flags/d' blivet/osinstall.py
+
     # Remove test involving pykickstart
     rm tests/blivet_test.py
     # Remove EDD tests, because they don't work within VM tests
