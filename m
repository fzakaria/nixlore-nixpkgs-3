From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New package: stdman
Date: Sat, 15 Nov 2014 02:36:53 +0000
Message-ID: <4988.patch.fb584cda374a@nixpkgs.nixlore.dev>
In-Reply-To: <4988@nixpkgs.nixlore.dev>
References: <4988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4988/commits/fb584cda374aa3551a7850991128dd16a02a76a6
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/stdman/default.nix | 31 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/documentation/stdman/default.nix

diff --git a/pkgs/data/documentation/stdman/default.nix b/pkgs/data/documentation/stdman/default.nix
new file mode 100644
index 000000000000..51ac354c2a92
--- /dev/null
+++ b/pkgs/data/documentation/stdman/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, curl, fetchgit }:
+
+stdenv.mkDerivation rec {
+  name = "stdman-${version}";
+  version = "d860212";
+
+  src = fetchgit {
+    url = "git://github.com/jeaye/stdman";
+    sha256 = "0fr4bw6rsddf95chdlwami9q1fwwfbk4di35zzi25zg72ibi12qz";
+    rev = "d860212767ca60472e33aa3bad22a3eac834b1f8";
+  };
+
+  preConfigure = "
+    substituteInPlace configure --replace /bin/bash /bin/sh;
+    substituteInPlace do_install --replace /bin/bash /bin/sh;
+  ";
+
+  buildInputs = [ curl ];
+  
+  meta = with stdenv.lib; {
+    description = "Formatted C++11/14 stdlib man pages (cppreference)";
+    longDescription = "stdman is a tool that parses archived HTML
+      files from cppreference and generates groff-formatted manual
+      pages for Unix-based systems. The goal is to provide excellent
+      formatting for easy readability.";
+    homepage = https://github.com/jeaye/stdman;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.twey ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 836d6cb9213d..b446bc3b42dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2377,6 +2377,8 @@ let
     inherit (gnome) libgnomeui scrollkeeper;
   };
 
+  stdman = callPackage ../data/documentation/stdman { };
+
   storebrowse = callPackage ../tools/system/storebrowse { };
 
   fusesmb = callPackage ../tools/filesystems/fusesmb { };
