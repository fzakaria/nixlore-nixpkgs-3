From: "Thor Erik Lie" <thor@thorerik.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Address change requests in PR
Date: Thu, 12 Apr 2018 12:12:42 +0000
Message-ID: <38842.patch.542d433bee13@nixpkgs.nixlore.dev>
In-Reply-To: <38842@nixpkgs.nixlore.dev>
References: <38842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38842/commits/542d433bee13303b917277397e3156fdc9e535f8
X-GitHub-Login: aidabeorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/mopidy-mpris/default.nix            | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/mopidy-mpris/default.nix b/pkgs/applications/audio/mopidy-mpris/default.nix
index 76fced97446a..1fef662a5eca 100644
--- a/pkgs/applications/audio/mopidy-mpris/default.nix
+++ b/pkgs/applications/audio/mopidy-mpris/default.nix
@@ -1,20 +1,25 @@
-{ stdenv, fetchFromGitHub, pythonPackages, mopidy }:
+{ stdenv, pythonPackages, mopidy, gst_all_1, glib-networking, gobjectIntrospection }:
 
 pythonPackages.buildPythonApplication rec {
-  name = "mopidy-mpris-${version}";
-
+  pname = "Mopidy-MPRIS";
   version = "1.4.0";
 
-  src = fetchFromGitHub {
-    owner = "mopidy";
-    repo = "mopidy-mpris";
-    rev = "v${version}";
-    sha256 = "0a8hd7vcvy2whmb9qamafx787rjnvnkz4z36ncnydi0dirbnc3d1";
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "0y90k3yzv8lq5g3lxfh4fys7bsmdvqgnwx2kjr00w5j3zrhmfcpa";
   };
 
+  buildInputs = with gst_all_1; [
+    gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad
+    glib-networking gobjectIntrospection
+  ];
+
   propagatedBuildInputs = with pythonPackages; [ mopidy ];
 
-  doCheck = false;
+  checkInputs = with pythonPackages; [ pytest mock gst-python pygobject3 pykka tornado requests ];
+  checkPhase = ''
+    py.test
+  '';
 
   meta = with stdenv.lib; {
     description = "Mopidy extension for controlling Mopidy via dbus";
