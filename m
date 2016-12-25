From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/88] blivet: Add patch to set NTFS formattable
Date: Sun, 25 Dec 2016 06:11:11 +0000
Message-ID: <21403.patch.e2a24488b93f@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/e2a24488b93f7e70081b852074c19ad33006c07a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though the ntfs3g utilities are available inside our test
environment, the format didn't get advertised as formattable because the
_formattable attribute wasn't set to True.

Submitted upstream at:

https://github.com/rhinstaller/blivet/pull/536

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../python-modules/blivet/default.nix            |  4 +++-
 .../python-modules/blivet/ntfs-formattable.patch | 16 ++++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/blivet/ntfs-formattable.patch

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index aef2b36214fa..26b1886e4c3e 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -19,7 +19,9 @@ buildPythonPackage rec {
   # Only works with Python 3!
   disabled = !isPy3k;
 
-  patches = [ ./no-hawkey.patch ./test-fixes.patch ./uuids.patch ];
+  patches = [
+    ./no-hawkey.patch ./test-fixes.patch ./uuids.patch ./ntfs-formattable.patch
+  ];
 
   postPatch = ''
     cat > blivet/kickstart_stubs.py <<EOF
diff --git a/pkgs/development/python-modules/blivet/ntfs-formattable.patch b/pkgs/development/python-modules/blivet/ntfs-formattable.patch
new file mode 100644
index 000000000000..e06d87dcf436
--- /dev/null
+++ b/pkgs/development/python-modules/blivet/ntfs-formattable.patch
@@ -0,0 +1,16 @@
+Submitted upstream at:
+
+  https://github.com/rhinstaller/blivet/pull/536
+
+diff --git a/blivet/formats/fs.py b/blivet/formats/fs.py
+index 67517d6..9693840 100644
+--- a/blivet/formats/fs.py
++++ b/blivet/formats/fs.py
+@@ -1026,6 +1026,7 @@ class NTFS(FS):
+     _type = "ntfs"
+     _labelfs = fslabeling.NTFSLabeling()
+     _resizable = True
++    _formattable = True
+     _min_size = Size("1 MiB")
+     _max_size = Size("16 TiB")
+     _packages = ["ntfsprogs"]
