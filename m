From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] adding the ruby-libvirt dependency
Date: Mon, 29 May 2017 07:42:52 +0000
Message-ID: <26202.patch.1d9798c8591b@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202/commits/1d9798c8591bbbed6e6b9ca5c1811ff507b88b9a
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 9 +++++++++
 pkgs/development/tools/vagrant_libvirt/default.nix   | 2 +-
 pkgs/development/tools/vagrant_libvirt/gemset.nix    | 2 +-
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 204c74436008..74ea4c823deb 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -22,6 +22,7 @@
 , pkgconfig , ncurses, xapian_1_2_22, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
 , cmake, libssh2, openssl, mysql, darwin, git, perl, pcre, gecode_3, curl
 , libmsgpack, qt48, libsodium, snappy, libossp_uuid, lxc, libpcap, xlibs, gtk2, buildRubyGem
+, libvirt
 }@args:
 
 let
@@ -196,6 +197,14 @@ in
     buildInputs = [ imagemagick pkgconfig which ];
   };
 
+  ruby-libvirt = attrs: {
+    buildInputs = [ libvirt ];
+    buildFlags = [
+      "--with-libvirt-include=${libvirt}/include"
+      "--with-libvirt-lib=${libvirt}/lib"
+    ];
+  };
+
   ruby-lxc = attrs: {
     buildInputs = [ lxc ];
   };
diff --git a/pkgs/development/tools/vagrant_libvirt/default.nix b/pkgs/development/tools/vagrant_libvirt/default.nix
index e5f1d4d93a7b..6d9c9527dd77 100644
--- a/pkgs/development/tools/vagrant_libvirt/default.nix
+++ b/pkgs/development/tools/vagrant_libvirt/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     gemfile = ./Gemfile;
     lockfile = ./Gemfile.lock;
     gemset = ./gemset.nix;
-    gemflags = "--with-libvirt-include=${libvirt}/include --with-libvirt-lib=${libvirt}/lib";
+    #gemflags = "--with-libvirt-include=${libvirt}/include --with-libvirt-lib=${libvirt}/lib";
   };
 
   #phases = [ "installPhase" ];
diff --git a/pkgs/development/tools/vagrant_libvirt/gemset.nix b/pkgs/development/tools/vagrant_libvirt/gemset.nix
index be5affe3eeb2..af6d76a84083 100644
--- a/pkgs/development/tools/vagrant_libvirt/gemset.nix
+++ b/pkgs/development/tools/vagrant_libvirt/gemset.nix
@@ -103,4 +103,4 @@
     };
     version = "0.0.40";
   };
-}
\ No newline at end of file
+}
