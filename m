From: "quinn" <6AA4FD@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Nicotine-plus: renamed from nicotineplus, license fixed, fetching from github
Date: Sun, 13 Jan 2019 00:39:38 +0000
Message-ID: <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
In-Reply-To: <53861@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861/commits/da9ab66e0a29b944cbc921ef17ea82bcd75e1ed2
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/nicotine-plus/default.nix  | 27 +++++++++++++++++++
 .../networking/p2p/nicotineplus/default.nix   | 25 -----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 28 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/nicotine-plus/default.nix
 delete mode 100644 pkgs/applications/networking/p2p/nicotineplus/default.nix

diff --git a/pkgs/applications/networking/p2p/nicotine-plus/default.nix b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
new file mode 100644
index 000000000000..8c84efe703e8
--- /dev/null
+++ b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, python2Packages }:
+
+python2Packages.buildPythonApplication rec {
+  pname = "nicotine-plus";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "Nicotine-Plus";
+    repo = "nicotine-plus";
+    rev = "${version}";
+    sha256 = "11j2qm67sszfqq730czsr2zmpgkghsb50556ax1vlpm7rw3gm33c";
+  };
+
+  propagatedBuildInputs = with python2Packages; [ pygobject2 pygtk mutagen ];
+
+  meta = with stdenv.lib; {
+    description = "Python Soulseek Client";
+    homepage = http://www.nicotine-plus.org/;
+    downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ "6AA4FD" ];
+    longDescription = ''
+    Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
+    a peer to peer file sharing network generally used for music.
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/p2p/nicotineplus/default.nix b/pkgs/applications/networking/p2p/nicotineplus/default.nix
deleted file mode 100644
index 3aba519c7158..000000000000
--- a/pkgs/applications/networking/p2p/nicotineplus/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, python2Packages }:
-
-python2Packages.buildPythonApplication rec {
-  pname = "nicotineplus";
-  version = "1.4.1";
-  src = fetchurl {
-    url = "https://github.com/Nicotine-Plus/nicotine-plus/archive/1.4.1.tar.gz";
-    sha256 = "1mmpjwa4c78b8325kxc8z629fa23653cr459dywlw7lqdlcyyf0v";
-  };
-
-  propagatedBuildInputs = with python2Packages; [ pygobject2 pygtk mutagen ];
-
-  meta = with stdenv.lib; {
-    description = "Python Soulseek Client";
-    homepage = http://www.nicotine-plus.org/;
-    downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ "6AA4FD" ];
-    platforms = platforms.all;
-    longDescription = ''
-    Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
-    a peer to peer file sharing network generally used for music.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcb4d3373d70..1d76e21aa27a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18298,7 +18298,7 @@ in
 
   ncmpcpp = callPackage ../applications/audio/ncmpcpp { };
 
-  nicotineplus = callPackage ../applications/networking/p2p/nicotineplus { };
+  nicotine-plus = callPackage ../applications/networking/p2p/nicotine-plus { };
 
   ympd = callPackage ../applications/audio/ympd { };
 
