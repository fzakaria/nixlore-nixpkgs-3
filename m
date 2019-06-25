From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldh_client: init at 0.0.1
Date: Tue, 25 Jun 2019 21:46:15 +0000
Message-ID: <63789.patch.8f8f1e5b5097@nixpkgs.nixlore.dev>
In-Reply-To: <63789@nixpkgs.nixlore.dev>
References: <63789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63789/commits/8f8f1e5b509715ec64e97330779ad7439d23dfdb
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ldh-client/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/ldh-client/default.nix

diff --git a/pkgs/development/python-modules/ldh-client/default.nix b/pkgs/development/python-modules/ldh-client/default.nix
new file mode 100644
index 000000000000..c8b3d832b5d8
--- /dev/null
+++ b/pkgs/development/python-modules/ldh-client/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, wrapGAppsHook, gobject-introspection, pygobject3, click, requests, networkmanager, networkmanager-openvpn}:
+
+buildPythonPackage rec {
+  pname = "ldh_client";
+  version = "0.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "19dqnrz2rvv4mc4l41wrnrnnlbls37bjgbfqk12p283g5d4c5xnh";
+  };
+
+  postPatch = ''
+      substituteInPlace "scripts/nm_tunnel_setup.py" --replace "/usr/lib/x86_64-linux-gnu/" "${networkmanager-openvpn}/lib/"
+  '';
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+  propagatedBuildInputs = [ gobject-introspection pygobject3 click requests networkmanager];
+
+  meta = with stdenv.lib; {
+    homepage = https://source.puri.sm/liberty/ldh_client;
+    description = "user-facing command-line client for interacting with a Liberty Deckplan Host (LDH)";
+    license = licenses.agpl3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f331128f0fb0..f77c599a74d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -520,6 +520,8 @@ in {
 
   langdetect = callPackage ../development/python-modules/langdetect { };
 
+  ldh-client = callPackage ../development/python-modules/ldh-client { };
+
   libmr = callPackage ../development/python-modules/libmr { };
 
   limitlessled = callPackage ../development/python-modules/limitlessled { };
