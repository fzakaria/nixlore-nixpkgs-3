From: "quinn" <6AA4FD@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nicotineplus: init at 1.4.1
Date: Sun, 13 Jan 2019 00:39:35 +0000
Message-ID: <53861.patch.a34da4c8a96f@nixpkgs.nixlore.dev>
In-Reply-To: <53861@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861/commits/a34da4c8a96f629bd91f934ccd4a4403c8a1f18c
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added myself (6AA4FD) to maintainer list
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../networking/p2p/nicotineplus/default.nix   | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/nicotineplus/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1b2345b1d74..98d75324efe8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23,6 +23,11 @@
     github = "1000101";
     name = "Jan Hrnko";
   };
+  "6AA4FD" = {
+    email = "6AA4FD@airmail.cc";
+    github = "6AA4FD";
+    name = "Quinn";
+  };
   a1russell = {
     email = "adamlr6+pub@gmail.com";
     github = "a1russell";
diff --git a/pkgs/applications/networking/p2p/nicotineplus/default.nix b/pkgs/applications/networking/p2p/nicotineplus/default.nix
new file mode 100644
index 000000000000..cb9a22ceea6b
--- /dev/null
+++ b/pkgs/applications/networking/p2p/nicotineplus/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, python2Packages }:
+
+python2Packages.buildPythonApplication rec {
+  pname = "nicotineplus";
+  version = "1.4.1";
+  src = fetchurl {
+    url = "https://github.com/Nicotine-Plus/nicotine-plus/archive/1.4.1.tar.gz";
+    sha256 = "1mmpjwa4c78b8325kxc8z629fa23653cr459dywlw7lqdlcyyf0v";
+  };
+
+  propagatedBuildInputs = with python2Packages; [ pygobject2 pygtk mutagen ];
+
+  meta = with stdenv.lib; {
+    description = "Python Soulseek Client";
+    homepage = http://www.nicotine-plus.org/;
+    downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ 6AA4FD ];
+    platforms = platforms.all;
+    longDescription = ''
+    Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
+    a peer to peer file sharing network generally used for music.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc50e9d44672..dcb4d3373d70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18298,6 +18298,8 @@ in
 
   ncmpcpp = callPackage ../applications/audio/ncmpcpp { };
 
+  nicotineplus = callPackage ../applications/networking/p2p/nicotineplus { };
+
   ympd = callPackage ../applications/audio/ympd { };
 
   nload = callPackage ../applications/networking/nload { };
