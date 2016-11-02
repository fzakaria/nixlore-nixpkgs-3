From: "Chuan-kai Lin" <cklin@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchapt: fetching Debian-compatible packages
Date: Wed, 02 Nov 2016 04:42:33 +0000
Message-ID: <20072.patch.97b87ff9450c@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072/commits/97b87ff9450c26895dfa838451b70d4132829f8e
X-GitHub-Login: cklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch implements fetchapt, a function that fetches
Debian-compatible binary packages from an APT repository. It also
updates the google-chrome package to use fetchapt.

fetchapt is designed to replace fetchurl when interacting with an APT
repository. Using fetchurl for this purpose requires specifying package
versions and hash values, which inconveniences maintainers (who need to
update the package file periodically) and users (who need wait longer to
see new versions in nixpkgs). The problem is particularly serious for
packages like google-chrome, which regularly releases new versions with
security fixes.

fetchapt does not require maintainers to specify package versions and
hash values; instead it extracts both from APT repository metadata. It
allows nixpkgs users to receive timely updates (i.e., as soon as they
become available on the APT repository) without constant churn on the
nixpkgs package definition.
---
 .../browsers/google-chrome/default.nix        |  25 ++--
 pkgs/build-support/fetchapt/default.nix       | 114 ++++++++++++++++++
 pkgs/build-support/fetchapt/prefetch.sh       |   4 +
 .../fetchapt/process-packages.sh              |  25 ++++
 .../build-support/fetchapt/process-release.sh |   8 ++
 pkgs/top-level/all-packages.nix               |   6 +-
 6 files changed, 166 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/build-support/fetchapt/default.nix
 create mode 100755 pkgs/build-support/fetchapt/prefetch.sh
 create mode 100755 pkgs/build-support/fetchapt/process-packages.sh
 create mode 100755 pkgs/build-support/fetchapt/process-release.sh

diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 531c5a7cf3d0..5e7569a276a5 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, buildEnv, fetchurl, patchelf, bash
+{ stdenv, buildEnv, fetchapt, patchelf, bash
 
 # Linked dynamic libraries.
 , glib, fontconfig, freetype, pango, cairo, libX11, libXi, atk, gconf, nss, nspr
 , libXcursor, libXext, libXfixes, libXrender, libXScrnSaver, libXcomposite
-, alsaLib, libXdamage, libXtst, libXrandr, expat, cups
+, libxcb, alsaLib, libXdamage, libXtst, libXrandr, expat, cups
 , dbus_libs, gtk2, gdk_pixbuf, gcc
 
 # Will crash without.
@@ -25,15 +25,10 @@
 
 # Necessary for USB audio devices.
 , pulseSupport ? true, libpulseaudio ? null
-
-# Only needed for getting information about upstream binaries
-, chromium
 }:
 
 with stdenv.lib;
 
-with chromium.upstream-info;
-
 let
   opusWithCustomModes = libopus.override {
     withCustomModes = true;
@@ -43,7 +38,7 @@ let
     stdenv.cc.cc
     glib fontconfig freetype pango cairo libX11 libXi atk gconf nss nspr
     libXcursor libXext libXfixes libXrender libXScrnSaver libXcomposite
-    alsaLib libXdamage libXtst libXrandr expat cups
+    libxcb alsaLib libXdamage libXtst libXrandr expat cups
     dbus_libs gtk2 gdk_pixbuf gcc
     systemd
     libexif
@@ -52,11 +47,13 @@ let
     bzip2 libcap
   ] ++ optional pulseSupport libpulseaudio;
 in stdenv.mkDerivation rec {
-  inherit version;
 
-  name = "google-chrome-${version}";
+  name = "google-chrome-${channel}";
 
-  src = binary;
+  src = fetchapt {
+    repository = https://dl.google.com/linux/chrome/deb;
+    package = name;
+  };
 
   buildInputs = [ patchelf ];
 
@@ -70,9 +67,9 @@ in stdenv.mkDerivation rec {
 
   installPhase = ''
     case ${channel} in
-      beta) appname=chrome-beta      dist=beta     ;;
-      dev)  appname=chrome-unstable  dist=unstable ;;
-      *)    appname=chrome           dist=stable   ;;
+      beta)      appname=chrome-beta      dist=beta     ;;
+      unstable)  appname=chrome-unstable  dist=unstable ;;
+      *)         appname=chrome           dist=stable   ;;
     esac
 
     exe=$out/bin/google-chrome-$dist
diff --git a/pkgs/build-support/fetchapt/default.nix b/pkgs/build-support/fetchapt/default.nix
new file mode 100644
index 000000000000..24e766ae701c
--- /dev/null
+++ b/pkgs/build-support/fetchapt/default.nix
@@ -0,0 +1,114 @@
+{ stdenv, coreutils, fetchurl, gzip, nix }:
+
+# Fetch the current version of a Debian-compatible binary package from an APT
+# repository. This function performs minimal parsing of APT repository metadata
+# to identify the current version of the named package, and returns a
+# derivation that fetches the package file.
+#
+# This function contains multiple chained derivations to support interleaved
+# downloading and parsing. Evaluating this function builds internal derivations
+# that fetch repository metadata files over network.
+#
+# This function is non-deterministic but cache-friendly. Evaluating always
+# downloads the base repository Release file so that the function can tell
+# whether the repository has been updated. If the Release file has not been
+# changed since last evaluation, all subsequent derivations will do nothing and
+# return cached results. Using this function to fetch different packages from
+# the same repository automatically reuses cached repository metadata files
+# where appropriate.
+
+let
+
+  # Fetch a file from a URL and produce a content-addressable result. This
+  # function is non-deterministic, but its result changes only if the fetched
+  # file changes.  Returns Nix store path to the fetched file.
+  prefetch = url:
+    builtins.readFile (stdenv.mkDerivation {
+      inherit nix url;
+      buildInputs = [ nix ];
+      name = "prefetch";
+      builder = ./prefetch.sh;
+      # TODO: support cusom cache TTL through parameterized trigger.
+      dummy = builtins.currentTime;
+    });
+
+  # Extract SHA256 hash of target path from the given Release file.
+  process_release = release: target:
+    builtins.readFile (stdenv.mkDerivation {
+      inherit release target;
+      name = "process-release";
+      builder = ./process-release.sh;
+    });
+
+  # Extract repository relative path and SHA256 hash of a package from
+  # the given Packages file.
+  process_packages = packages: target:
+    let
+      info = stdenv.mkDerivation {
+        inherit coreutils gzip packages target;
+        buildInputs = [ coreutils gzip ];
+        name = "process-packages-${target}";
+        builder = ./process-packages.sh;
+      };
+    in {
+      filename = builtins.readFile "${info}/filename";
+      sha256 = builtins.readFile "${info}/sha256";
+    };
+
+in
+
+{ # Base URL for the APT repository, as listed in the sources.list file on
+  # Debian-based systems. The URL cannot be a mirror reference because some
+  # files are not fetched through fetchurl. Example:
+  # http://http.debian.net/debian
+  repository
+
+, # Debian distribution, which can be a release codename (e.g., sid) or a suite
+  # (e.g., stable).
+  distribution ? "stable"
+
+, # Debian package component, which is typically one of main, contrib, and
+  # non-free.
+  component ? "main"
+
+, # Debian package architecture, as listed in www.debian.org/ports.
+  arch ? "amd64"
+
+, # Name of the Debian package to fetch, without version number (e.g., bash).
+  package
+}:
+
+rec {
+
+  dist_base = "${repository}/dists/${distribution}";
+
+  # Fetch the repository top-level Release file, which lists the SHA256 hash of
+  # the Packages file (to be obtained next). This step does not check hash
+  # value because its purpose is to fetch the current version of the file.
+  # TODO: support secure APT (wiki.debian.org/SecureApt).
+  release_file = prefetch "${dist_base}/Release";
+
+  # Fetch the relevant Packages.gz file and verify its integrity using the hash
+  # value obtained from the Release file. This step chooses to fetch the gzip
+  # compressed version of the Packages file, which seems to be most commonly
+  # available in APT repositories.
+  # TODO: support uncompressed and other compression formats.
+  # TODO: support downloading source packages (cf. binary packages).
+  packages_ref = "${component}/binary-${arch}/Packages.gz";
+  packages_file = fetchurl {
+    url = "${dist_base}/${packages_ref}";
+    sha256 = process_release release_file packages_ref;
+  };
+
+  # Search the Packages file for the named package, and extract the relative
+  # file path and the hash value of the package.
+  package_info = process_packages packages_file package;
+
+  # Download the package file and verify its integrity.
+  package_file = fetchurl {
+    url = "${repository}/${package_info.filename}";
+    sha256 = package_info.sha256;
+  };
+
+}.package_file
+
diff --git a/pkgs/build-support/fetchapt/prefetch.sh b/pkgs/build-support/fetchapt/prefetch.sh
new file mode 100755
index 000000000000..7156706d76d6
--- /dev/null
+++ b/pkgs/build-support/fetchapt/prefetch.sh
@@ -0,0 +1,4 @@
+#!/bin/sh -e
+NIX_REMOTE=daemon "${nix}/bin/nix-prefetch-url" \
+  --type sha256 --print-path "${url}" \
+  | { read hash ; read store ; echo -n "${store}" > "${out}" ; }
diff --git a/pkgs/build-support/fetchapt/process-packages.sh b/pkgs/build-support/fetchapt/process-packages.sh
new file mode 100755
index 000000000000..95c1a23d4a57
--- /dev/null
+++ b/pkgs/build-support/fetchapt/process-packages.sh
@@ -0,0 +1,25 @@
+#!/bin/sh -e
+PATH="${coreutils}/bin:${gzip}/bin"
+
+name_pattern="^Package:[[:space:]]+${target}$"
+filename_pattern="^Filename:[[:space:]]+([^[:space:]]+)$"
+sha256_pattern="^SHA256:[[:space:]]+([[:xdigit:]]{64})$"
+
+mkdir "${out}"
+unset in_package has_filename has_sha256
+while read line; do
+  if [[ -z "${in_package}" ]]; then
+    if [[ $line =~ $name_pattern ]]; then
+      in_package=yes
+    fi
+  else
+    if [[ $line =~ $filename_pattern ]]; then
+      echo -n "${BASH_REMATCH[1]}" > "${out}/filename"
+      has_filename=yes
+    elif [[ $line =~ $sha256_pattern ]]; then
+      echo -n "${BASH_REMATCH[1]}" > "${out}/sha256"
+      has_sha256=yes
+    fi
+    [[ "${has_filename}" && "${has_sha256}" ]] && break
+  fi
+done < <( zcat "${packages}" )
diff --git a/pkgs/build-support/fetchapt/process-release.sh b/pkgs/build-support/fetchapt/process-release.sh
new file mode 100755
index 000000000000..1fa968e04900
--- /dev/null
+++ b/pkgs/build-support/fetchapt/process-release.sh
@@ -0,0 +1,8 @@
+#!/bin/sh -e
+pattern="^([[:xdigit:]]{64})[[:space:]]+[[:digit:]]+[[:space:]]+${target}$"
+while read line; do
+  if [[ $line =~ $pattern ]]; then
+    echo -n "${BASH_REMATCH[1]}" >> ${out}
+    break
+  fi
+done < ${release}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24b85eff7ee5..cfc6671850d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -132,6 +132,8 @@ in
       else throw "You need an adc_pass attribute in your config to download files from Apple Developer Connection";
   };
 
+  fetchapt = callPackage ../build-support/fetchapt { };
+
   fetchbower = callPackage ../build-support/fetchbower {
     inherit (nodePackages) bower2nix;
   };
@@ -13140,9 +13142,9 @@ in
 
   google-chrome = callPackage ../applications/networking/browsers/google-chrome { gconf = gnome2.GConf; };
 
-  google-chrome-beta = google-chrome.override { chromium = chromiumBeta; channel = "beta"; };
+  google-chrome-beta = google-chrome.override { channel = "beta"; };
 
-  google-chrome-dev = google-chrome.override { chromium = chromiumDev; channel = "dev"; };
+  google-chrome-dev = google-chrome.override { channel = "unstable"; };
 
   googleearth = callPackage_i686 ../applications/misc/googleearth { };
 
