From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] volume_key: init at 0.3.9
Date: Sun, 25 Feb 2018 15:45:50 +0000
Message-ID: <35551.patch.ed660e3a7514@nixpkgs.nixlore.dev>
In-Reply-To: <35551@nixpkgs.nixlore.dev>
References: <35551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35551/commits/ed660e3a75145363d7d1332350bf8a887f79f84d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/volume-key/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/volume-key/default.nix

diff --git a/pkgs/development/libraries/volume-key/default.nix b/pkgs/development/libraries/volume-key/default.nix
new file mode 100644
index 000000000000..f267232150de
--- /dev/null
+++ b/pkgs/development/libraries/volume-key/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchgit, fetchpatch, autoreconfHook, pkgconfig, gettext, python2
+, swig, glib, utillinux, cryptsetup, nss, gpgme
+}:
+
+let
+  version = "0.3.9";
+in stdenv.mkDerivation rec {
+  name = "volume_key-${version}";
+
+  src = fetchgit {
+    url = https://pagure.io/volume_key.git;
+    rev = name;
+    sha256 = "1773432gd9vhwj7lfmk6bwybm7lkc3rmblp865gm0flkqlkhr537";
+  };
+
+  outputs = [ "out" "man" "dev" ];
+  outputBin = "dev";
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig gettext python2 swig ];
+
+  buildInputs = [ glib cryptsetup nss utillinux gpgme ];
+
+  patches = [
+    # Do not include config.h in libvolume_key.h
+    (fetchpatch {
+      url = https://pagure.io/volume_key/c/8f8698aba19b501f01285e9eec5c18231fc6bcea.patch;
+      sha256 = "0jcrakjgzjb8zmzlyv40fiwkzr2j0ni8ksgg6633x9zkf4q5ay9n";
+    })
+    # Fix compatibility with cryptsetup 2.0
+    (fetchpatch {
+      url = https://pagure.io/volume_key/c/ecef526a51c5a276681472fd6df239570c9ce518.patch;
+      sha256 = "1cadn7hd2q05yjlvvnnwy6vdwxs8wvm48ab7jqrpby7l7jz4zmx2";
+    })
+    # Use pkg-config for locating Python.h
+    # https://pagure.io/volume_key/pull-request/12
+    (fetchpatch {
+      url = https://pagure.io/fork/cathay4t/volume_key/c/028106f408206dcabece6ee7cbe09ef3bb327988.patch;
+      sha256 = "1c82wilr5kxjq04740xcd9pmxzrk82g7mn2sicbz0g7x5c1qgs0b";
+    })
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A library for manipulating storage volume encryption keys and storing them separately from volumes to handle forgotten passphrases, and the associated command-line tool";
+    homepage = https://pagure.io/volume_key/;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c02e0ab935f..d2d0c3618e62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5189,6 +5189,8 @@ with pkgs;
 
   vobsub2srt = callPackage ../tools/cd-dvd/vobsub2srt { };
 
+  volume_key = callPackage ../development/libraries/volume-key { };
+
   vorbisgain = callPackage ../tools/misc/vorbisgain { };
 
   vpnc = callPackage ../tools/networking/vpnc { };
