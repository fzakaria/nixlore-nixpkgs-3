From: "Roosembert Palacios" <roosembert.palacios@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] processing: 2.2.1 -> 3.3.6
Date: Mon, 12 Mar 2018 18:04:52 +0000
Message-ID: <36875.patch.dc3a842bf7b1@nixpkgs.nixlore.dev>
In-Reply-To: <36875@nixpkgs.nixlore.dev>
References: <36875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36875/commits/dc3a842bf7b1158909a437ddc94880f2b3e5476c
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roosembert Palacios <roosembert.palacios@epfl.ch>
---
 .../graphics/processing/default.nix           |   7 +-
 .../graphics/processing/use-nixpkgs-jre.patch | 101 +++++++-----------
 2 files changed, 45 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
index 12ff5c772402..a6e5c2f1d589 100644
--- a/pkgs/applications/graphics/processing/default.nix
+++ b/pkgs/applications/graphics/processing/default.nix
@@ -2,11 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "processing-${version}";
-  version = "2.2.1";
+  rev = "0263";
+  version = "3.3.6";
 
   src = fetchurl {
-    url = "https://github.com/processing/processing/archive/processing-0227-${version}.tar.gz";
-    sha256 = "1r8q5y0h4gpqap5jwkspc0li6566hzx5chr7hwrdn8mxlzsm50xk";
+    url = "https://github.com/processing/processing/archive/processing-${rev}-${version}.tar.gz";
+    sha256 = "0y5ib4yp429dx9ira3knhv4209a74sjncciwrngdblk9j7in30wl";
   };
 
   # Stop it trying to download its own version of java
diff --git a/pkgs/applications/graphics/processing/use-nixpkgs-jre.patch b/pkgs/applications/graphics/processing/use-nixpkgs-jre.patch
index 8f6a5e2018e1..73a22507fd04 100644
--- a/pkgs/applications/graphics/processing/use-nixpkgs-jre.patch
+++ b/pkgs/applications/graphics/processing/use-nixpkgs-jre.patch
@@ -1,30 +1,17 @@
-From d1fb63255ff028ecc9cc66d5a6b21b24031b4b4a Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Cillian=20de=20R=C3=B3iste?= <cillian.deroiste@gmail.com>
-Date: Tue, 26 Aug 2014 00:07:58 +0200
-Subject: [PATCH] patch
-
----
- build/build.xml | 42 +++++++++++++++++++++---------------------
- 1 file changed, 21 insertions(+), 21 deletions(-)
-
-diff --git a/build/build.xml b/build/build.xml
-index 4d0f0b2..c3f5c09 100755
---- a/build/build.xml
+diff --git a/build/build.xml.orig b/build/build.xml
+index 42b75ea..dc79cae 100644
+--- a/build/build.xml.orig
 +++ b/build/build.xml
-@@ -640,10 +640,11 @@
- 	      value="jre-tools-6u37-linux${sun.arch.data.model}.tgz" />
-     -->
+@@ -781,7 +781,7 @@
+     <fail message="wrong platform (${os.name})" />
+   </target>
+ 
+-  <target name="linux-build" depends="ignore-tools, check-linux-arm32, check-linux-arm64, revision-check, linux-check-os, jre-download, subprojects-build, subprojects-build-linux-arm32, subprojects-build-linux-arm64" description="Build Linux version">
++  <target name="linux-build" depends="ignore-tools, check-linux-arm32, check-linux-arm64, revision-check, linux-check-os, subprojects-build, subprojects-build-linux-arm32, subprojects-build-linux-arm64" description="Build Linux version">
+     <mkdir dir="linux/work" />
  
-+    <!--
-     <get src="http://processing.googlecode.com/files/${jre.file}" 
- 	 dest="linux/jre.tgz" 
- 	 usetimestamp="true" />
--
-+    -->
- <!--	   
-     Cannot use ant version of tar because it doesn't preserve properties.
-     <untar compression="gzip" 
-@@ -655,39 +656,38 @@
+     <copy todir="linux/work">
+@@ -857,16 +857,16 @@
  <!--
      http://www.gnu.org/software/tar/manual/html_section/transform.html
  -->
@@ -32,57 +19,51 @@ index 4d0f0b2..c3f5c09 100755
 +    <!-- <exec executable="tar" dir="linux"> -->
        <!-- Change directory -->
        <!--
-       <arg value="-C" /> 
+       <arg value="-C" />
        <arg value="linux/work" />
        <arg value="-xzpf" />
        -->
 -      <arg value="xfz" />
--      <arg value="jre.tgz"/>
+-      <arg value="../${jre.tgz.path}"/>
 -    </exec>
-+    <!--   <arg value="xfz" /> -->
-+    <!--   <arg value="jre.tgz"/> -->
++      <!-- <arg value="xfz" /> -->
++      <!-- <arg value="../${jre.tgz.path}"/> -->
 +    <!-- </exec> -->
  
-     <!--
-     We only want to move when the folder didn't exist before
-     <move file="linux/jre1.7.0_40" tofile="linux/work/java" />
-     -->
+     <!-- use the jre subfolder when having downloaded a JDK file -->
+     <condition property="jre.dir" value="jdk${jdk.esoteric}/jre">
+@@ -879,24 +879,23 @@
+       </not>
+     </condition>
+ 
 -    <exec executable="rsync" dir="linux">
 -      <arg value="-a" />
 -      <arg value="--delete" />
--      <arg value="jre1.7.0_40/" />
--      <arg value="work/java" />
+-      <arg value="${jre.dir}/" />
+-      <arg value="work/java/" />
 -    </exec>
--    <delete dir="linux/jre1.7.0_40" />
 +    <!-- <exec executable="rsync" dir="linux"> -->
-+    <!--   <arg value="-a" /> -->
-+    <!--   <arg value="jre1.7.0_40/" /> -->
-+    <!--   <arg value="work/java" /> -->
++      <!-- <arg value="-a" /> -->
++      <!-- <arg value="${jre.dir}/" /> -->
++      <!-- <arg value="work/java/" /> -->
 +    <!-- </exec> -->
-+    <!-- <delete dir="linux/jre1.7.0_40" /> -->
+ 
+-    <delete dir="linux/jre${jdk.esoteric}" failonerror="false" />
+-    <delete dir="linux/jdk${jdk.esoteric}" failonerror="false" />
++    <!-- <delete dir="linux/jre${jdk.esoteric}" failonerror="false" /> -->
++    <!-- <delete dir="linux/jdk${jdk.esoteric}" failonerror="false" /> -->
  
      <!-- Remove unused JRE bloat. -->
--    <delete> 
--      <fileset refid="javafx-basics" />
--      <fileset refid="javafx-linux-${sun.arch.data.model}" />
+-    <delete failonerror="true">
++    <!-- <delete failonerror="true"> -->
+       <!--
+       <fileset refid="javafx-basics" />
+       <fileset refid="javafx-linux-${sun.arch.data.model}" />
+       -->
 -      <fileset refid="jre-optional-linux" />
 -    </delete>
--
--    <copy todir="linux/work/java/lib/fonts">
--      <fileset dir="shared/lib/fonts" includes="*" />
--    </copy>
-+    <!-- <delete>  -->
-+    <!--   <fileset refid="javafx-basics" /> -->
-+    <!--   <fileset refid="javafx-linux-${sun.arch.data.model}" /> -->
-+    <!--   <fileset refid="jre-optional-linux" /> -->
++      <!-- <fileset refid="jre-optional-linux" /> -->
 +    <!-- </delete> -->
-+
-+    <!-- <copy todir="linux/work/java/lib/fonts"> -->
-+    <!--   <fileset dir="shared/lib/fonts" includes="*" /> -->
-+    <!-- </copy> -->
- 
    </target>
-   
--- 
-2.1.0
-
+ 
+   <target name="linux-run" depends="linux-build"
