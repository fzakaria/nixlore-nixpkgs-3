From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] lsb-release: Use Nix store references for cat and getopt
Date: Wed, 03 Jul 2019 18:14:37 +0000
Message-ID: <64258.patch.7e02b1898636@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258/commits/7e02b1898636ca7f617732912737682a2b9a01aa
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lsb-release/default.nix    |  6 +++++-
 pkgs/os-specific/linux/lsb-release/lsb_release.sh | 12 ++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/lsb-release/default.nix b/pkgs/os-specific/linux/lsb-release/default.nix
index 07c1a3d194ce..7ab10bfac124 100644
--- a/pkgs/os-specific/linux/lsb-release/default.nix
+++ b/pkgs/os-specific/linux/lsb-release/default.nix
@@ -1,4 +1,6 @@
-{ substituteAll, lib }:
+{ substituteAll, lib
+, coreutils, getopt
+}:
 
 substituteAll {
   name = "lsb_release";
@@ -8,6 +10,8 @@ substituteAll {
   dir = "bin";
   isExecutable = true;
 
+  inherit coreutils getopt;
+
   meta = with lib; {
     description = "Prints certain LSB (Linux Standard Base) and Distribution information";
     license = [ licenses.mit ];
diff --git a/pkgs/os-specific/linux/lsb-release/lsb_release.sh b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
index b3f3a10a83d3..e2bd83f68f8d 100644
--- a/pkgs/os-specific/linux/lsb-release/lsb_release.sh
+++ b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
@@ -4,7 +4,7 @@ set -o errexit
 set -o nounset
 
 show_help() {
-  cat << EOF
+  @coreutils@/bin/cat << EOF
 Usage: lsb_release [options]
 
 Options:
@@ -29,9 +29,9 @@ codename=0
 all=0
 short=0
 
-getopt --test > /dev/null && rc=$? || rc=$?
+@getopt@/bin/getopt --test > /dev/null && rc=$? || rc=$?
 if [[ $rc -ne 4 ]]; then
-  # This shouldn't happen on any recent GNU system.
+  # This shouldn't happen.
   echo "Warning: Enhanced getopt not supported, please open an issue." >&2
 else
   # Define all short and long options.
@@ -39,11 +39,7 @@ else
   LONG=help,version,id,description,release,codename,all,short
 
   # Parse all options.
-  PARSED=`getopt --options $SHORT --longoptions $LONG --name "$0" -- "$@"`
-  if [[ $? -ne 0 ]]; then
-    # getopt will print an error
-    exit 1
-  fi
+  PARSED=`@getopt@/bin/getopt --options $SHORT --longoptions $LONG --name "$0" -- "$@"`
 
   eval set -- "$PARSED"
 fi
