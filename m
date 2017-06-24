From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mopidy-mpris: init at 1.3.1
Date: Sat, 24 Jun 2017 22:37:04 +0000
Message-ID: <26830.patch.16153274ed21@nixpkgs.nixlore.dev>
In-Reply-To: <26830@nixpkgs.nixlore.dev>
References: <26830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26830/commits/16153274ed2106f208774e0a688406e29238189c
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/mopidy-mpris/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy-mpris/default.nix

diff --git a/pkgs/applications/audio/mopidy-mpris/default.nix b/pkgs/applications/audio/mopidy-mpris/default.nix
new file mode 100644
index 000000000000..e588078b3914
--- /dev/null
+++ b/pkgs/applications/audio/mopidy-mpris/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, pythonPackages, mopidy }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "mopidy-mpris-${version}";
+
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "mopidy";
+    repo = "mopidy-mpris";
+    rev = "v${version}";
+    sha256 = "0adpfnphn5px7wcbv9z5nxwhaq0hj4khzv1vkmv5g3ag9c6cv01l";
+  };
+
+  propagatedBuildInputs = [
+    mopidy
+    pythonPackages.pykka
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/mopidy/mopidy-mpris";
+    description = "Mopidy extension for controlling Mopidy through the MPRIS D-Bus interface";
+    license = licenses.asl20;
+    maintainers = [ maintainers.rvolosatovs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31fc83d45165..38159735f61d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15000,6 +15000,8 @@ with pkgs;
 
   mopidy-musicbox-webclient = callPackage ../applications/audio/mopidy-musicbox-webclient { };
 
+  mopidy-mpris = callPackage ../applications/audio/mopidy-mpris { };
+
   motif = callPackage ../development/libraries/motif { };
 
   mozplugger = callPackage ../applications/networking/browsers/mozilla-plugins/mozplugger {};
