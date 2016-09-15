From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchdir: recursive directory fetcher (wget)
Date: Thu, 15 Sep 2016 00:27:37 +0000
Message-ID: <18613.patch.57ec99df8d45@nixpkgs.nixlore.dev>
In-Reply-To: <18613@nixpkgs.nixlore.dev>
References: <18613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18613/commits/57ec99df8d4593e310c3f93bdc095132019b0ae9
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchdir is able to download a complete directory recursively, by using
wget’s `--recursive` option. This is sometimes necessary, when upstream
doesn’t provide archived releases.

The builder is as simple as it gets and only supports sha256 for
now (since upstream can’t provide hashes anyway).
---
 pkgs/build-support/fetchdir/builder.sh  | 17 +++++++++++++
 pkgs/build-support/fetchdir/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/build-support/fetchdir/builder.sh
 create mode 100644 pkgs/build-support/fetchdir/default.nix

diff --git a/pkgs/build-support/fetchdir/builder.sh b/pkgs/build-support/fetchdir/builder.sh
new file mode 100644
index 000000000000..fee88329998d
--- /dev/null
+++ b/pkgs/build-support/fetchdir/builder.sh
@@ -0,0 +1,17 @@
+source $stdenv/setup
+
+mkdir $out
+
+# as in fetchurl ignoring the ssl certificate is not a problem
+# because we compare with the cryptographic hash anyway.
+wget --recursive \
+     --no-parent \
+     --no-host-directories \
+     --cut-dirs=$cut_dirs \
+     --convert-links \
+     --directory-prefix=$out \
+     --no-check-certificate \
+     --no-verbose \
+     "${url}"
+
+stopNest
diff --git a/pkgs/build-support/fetchdir/default.nix b/pkgs/build-support/fetchdir/default.nix
new file mode 100644
index 000000000000..f707e5be4a29
--- /dev/null
+++ b/pkgs/build-support/fetchdir/default.nix
@@ -0,0 +1,33 @@
+# Fetches a directory recursively
+# IMPORTANT: The hash will change when upstream touches a file
+# in the folder. So make sure that doesn’t happen or older
+# nixpkgs version will have broken derivations!
+
+# Note that this is a last solution when all other fetchers
+# are not up to the job. In particular, if there’s only a small
+# number of files use fetchurl and enter their hashes manually.
+# Even if it’s a lot of files, it might be better to create a mirror
+# repository and make a release.
+
+{ stdenv, wget }:
+{ url, sha256 ? ""
+# the number of directory components that should be ignored
+# see wget(1) option --cut-dirs
+, cut-dirs ? 0 }:
+
+assert builtins.isInt cut-dirs;
+
+stdenv.mkDerivation {
+  name = "${baseNameOf (toString url)}-srcdir";
+
+  buildInputs = [ wget ];
+  builder = ./builder.sh;
+  cut_dirs = cut-dirs;
+  inherit url;
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = sha256;
+
+  impureEnvVars = stdenv.lib.fetchers.proxyImpureEnvVars;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2edce7918994..8ce4d16c3322 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -154,6 +154,8 @@ in
 
   fetchdarcs = callPackage ../build-support/fetchdarcs { };
 
+  fetchdir = callPackage ../build-support/fetchdir { };
+
   fetchfossil = callPackage ../build-support/fetchfossil { };
 
   fetchgit = callPackage ../build-support/fetchgit {
