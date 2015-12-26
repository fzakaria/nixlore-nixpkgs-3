From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy-subsonic: init at 1.0.0
Date: Sat, 26 Dec 2015 07:52:44 +0000
Message-ID: <11954.patch.929e01c4bc65@nixpkgs.nixlore.dev>
In-Reply-To: <11954@nixpkgs.nixlore.dev>
References: <11954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11954/commits/929e01c4bc659e1b0ae54f01a3db8e42f5311c4a
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/mopidy-subsonic/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            | 17 ++++++++++++++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy-subsonic/default.nix

diff --git a/pkgs/applications/audio/mopidy-subsonic/default.nix b/pkgs/applications/audio/mopidy-subsonic/default.nix
new file mode 100644
index 000000000000..0b27cc5c9213
--- /dev/null
+++ b/pkgs/applications/audio/mopidy-subsonic/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, pythonPackages, mopidy }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "mopidy-subsonic-${version}";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/source/M/Mopidy-Subsonic/Mopidy-Subsonic-${version}.tar.gz";
+    sha256 = "0wmf0a7aynvn32pf8p02d53a8vg3l33yvwfwdy4gcx93pm3psgp2";
+  };
+
+  propagatedBuildInputs = [ mopidy pythonPackages.py-sonic pythonPackages.pykka ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = http://www.mopidy.com/;
+    description = "Mopidy backend extension for playing music from Subsonic Music Streamer";
+    license = licenses.mit;
+    maintainers = [ maintainers.jgillich ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a8c459a0194..e216041e0c7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12488,6 +12488,8 @@ let
 
   mopidy-spotify-tunigo = callPackage ../applications/audio/mopidy-spotify-tunigo { };
 
+  mopidy-subsonic = callPackage ../applications/audio/mopidy-subsonic { };
+
   mopidy-youtube = callPackage ../applications/audio/mopidy-youtube { };
 
   mopidy-soundcloud = callPackage ../applications/audio/mopidy-soundcloud { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b47880507843..8a5dbfacc5c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13823,6 +13823,23 @@ in modules // {
     };
   };
 
+
+  py-sonic = buildPythonPackage rec {
+    name = "py-sonic-${version}";
+    version = "0.4.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/py-sonic/py-sonic-${version}.tar.gz";
+      sha256 = "0wq4j56r6gnfhi9xjcn5jzyrg5ll41x0zg6xys7cw1v4fdsqd7hp";
+    };
+
+    meta = {
+      description = "A python library to wrap the Subsonic REST API ";
+      license = licenses.gpl3;
+      maintainer = with maintainers; [ jgillich ];
+    };
+  };
+
   pysoundfile = buildPythonPackage rec {
     name = "pysoundfile-${version}";
     version = "0.8.1";
