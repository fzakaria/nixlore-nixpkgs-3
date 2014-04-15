From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] Make smartmontools deterministic.
Date: Tue, 15 Apr 2014 14:02:36 +0000
Message-ID: <2281.patch.fd1101ab9496@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/fd1101ab949606f1c2b808432aa15329200321ab
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/smartmontools/default.nix          |  6 +++++-
 .../system/smartmontools/no-dates-in-binary.patch    | 12 ++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/system/smartmontools/no-dates-in-binary.patch

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 0290d1961ce5..61150b127036 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -16,11 +16,15 @@ stdenv.mkDerivation rec {
     sha256 = "0nq6jvfh8nqwfrvp6fb6qs2rdydi3i9xgpi7p7vb83xvg42ncvs8";
   };
 
-  patchPhase = ''
+  prePatch = ''
     : cp ${driverdb} drivedb.h
     sed -i -e 's@which which >/dev/null || exit 1@alias which="type -p"@' update-smart-drivedb.in
   '';
 
+  patches = [ ./no-dates-in-binary.patch ];
+
+  useFakeTime = 1;
+
   meta = {
     description = "Tools for monitoring the health of hard drivers";
     homepage = "http://smartmontools.sourceforge.net/";
diff --git a/pkgs/tools/system/smartmontools/no-dates-in-binary.patch b/pkgs/tools/system/smartmontools/no-dates-in-binary.patch
new file mode 100644
index 000000000000..4ccad7c50de0
--- /dev/null
+++ b/pkgs/tools/system/smartmontools/no-dates-in-binary.patch
@@ -0,0 +1,12 @@
+diff -ur smartmontools-6.2.orig/configure smartmontools-6.2/configure
+--- smartmontools-6.2.orig/configure	2013-07-26 19:39:04.000000000 +0200
++++ smartmontools-6.2/configure	2014-04-12 17:30:57.023293078 +0200
+@@ -2390,6 +2390,8 @@
+ 
+ 
+ smartmontools_configure_date=`date -u +'%Y-%m-%d %T %Z'`
++smartmontools_configure_date="1970-01-01 00:00:01 UTC"
++
+ smartmontools_cvs_tag=`echo '$Id: configure.ac 3841 2013-07-26 17:38:57Z chrfranke $'`
+ smartmontools_release_date=2013-07-26
+ smartmontools_release_time="17:38:20 UTC"
