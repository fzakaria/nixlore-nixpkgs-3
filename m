From: =?utf-8?q?Juho_=C3=96stman?= <juho.ostman@kapsi.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] portecle: init at 1.9
Date: Fri, 16 Oct 2015 20:05:57 +0000
Message-ID: <10424.patch.afffe8244207@nixpkgs.nixlore.dev>
In-Reply-To: <10424@nixpkgs.nixlore.dev>
References: <10424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10424/commits/afffe8244207fcba2f5a0c6bf1695a471c99062a
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/portecle/default.nix   | 29 ++++++++++
 .../misc/portecle/remove-pack200.patch        | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/misc/portecle/default.nix
 create mode 100644 pkgs/applications/misc/portecle/remove-pack200.patch

diff --git a/pkgs/applications/misc/portecle/default.nix b/pkgs/applications/misc/portecle/default.nix
new file mode 100644
index 000000000000..9ab1fdbd6825
--- /dev/null
+++ b/pkgs/applications/misc/portecle/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, makeWrapper, unzip, bcprov, bcpkix, ant, jdk } :
+stdenv.mkDerivation rec {
+  name = "portecle-1.9";
+  src = fetchurl {
+    url = "mirror://sourceforge/portecle/${name}-src.zip";
+    sha256 = "43efae9c9d20dd373f0a371c1506314afe5a10f88382e45671e06c2d0547b5e0";
+  };
+  nativeBuildInputs = [ ant jdk unzip makeWrapper ];
+  patches = [ ./remove-pack200.patch ];
+  buildPhase = ''
+    rm lib/*.jar
+    ln -s ${bcprov}/share/java/*.jar lib/bcprov-jdk15on-152.jar
+    ln -s ${bcpkix}/share/java/*.jar lib/bcpkix-jdk15on-152.jar
+    ant
+  '';
+  installPhase = ''
+    mkdir -p $out/bin $out/lib/portecle
+    cp build/portecle.jar $out/lib/portecle
+    ln -s ${bcprov}/share/java/*.jar $out/lib/portecle/bcprov.jar
+    ln -s ${bcpkix}/share/java/*.jar $out/lib/portecle/bcpkix.jar
+    makeWrapper ${jdk.jre}/bin/java $out/bin/portecle --add-flags "-jar $out/lib/portecle/portecle.jar"
+  '';
+  meta = {
+    description = "A user friendly GUI for creating, managing and examining keystores, keys etc.";
+    homepage = "http://portecle.sourceforge.net/";
+    license = stdenv.lib.licenses.gpl2Plus;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/applications/misc/portecle/remove-pack200.patch b/pkgs/applications/misc/portecle/remove-pack200.patch
new file mode 100644
index 000000000000..2570e935cce0
--- /dev/null
+++ b/pkgs/applications/misc/portecle/remove-pack200.patch
@@ -0,0 +1,54 @@
+diff --git a/build.xml b/build.xml
+index 5517939..b67bb8b 100644
+--- a/build.xml
++++ b/build.xml
+@@ -26,7 +26,7 @@
+ 
+   <property name="bcprov.jar" value="${lib}/bcprov-jdk15on-152.jar" />
+   <property name="bcpkix.jar" value="${lib}/bcpkix-jdk15on-152.jar" />
+-  <property name="pack200.jar" value="${lib}/deployment-ant-pack200-1.0.jar"/>
++ <!-- <property name="pack200.jar" value="${lib}/deployment-ant-pack200-1.0.jar"/> -->
+ 
+   <property name="build.debug" value="true" />
+   <property name="build.debuglevel" value="lines,source" />
+@@ -45,8 +45,8 @@
+     <pathelement location="${bcpkix.jar}" />
+   </path>
+ 
+-  <typedef resource="org/jdesktop/deployment/ant/pack200/antlib.xml"
+-           classpath="${pack200.jar}"/>
++<!--  <typedef resource="org/jdesktop/deployment/ant/pack200/antlib.xml"
++           classpath="${pack200.jar}"/> -->
+ 
+   <presetdef name="signjar" uri="urn:net.sf.portecle">
+     <signjar
+@@ -58,9 +58,9 @@
+       sigfile="PORTECLE"/>
+   </presetdef>
+ 
+-  <presetdef name="pack200" uri="urn:net.sf.portecle">
++<!--  <presetdef name="pack200" uri="urn:net.sf.portecle">
+     <pack200 effort="9"/>
+-  </presetdef>
++  </presetdef> -->
+ 
+   <presetdef name="zip" uri="urn:net.sf.portecle">
+     <zip level="9"/>
+@@ -138,7 +138,7 @@
+     </jar>
+   </target>
+ 
+-  <target name="webstart" depends="jar" description="Builds Java Web Start dir">
++ <!-- <target name="webstart" depends="jar" description="Builds Java Web Start dir">
+     <mkdir dir="${build}/webstart"/>
+ 
+     <copy todir="${build}/webstart" flatten="true" preservelastmodified="true">
+@@ -198,7 +198,7 @@
+     </copy>
+     <xmlvalidate file="${build}/webstart/portecle.jnlp"/>
+ 
+-  </target>
++  </target> -->
+ 
+   <target name="javadoc">
+     <mkdir dir="${build}/api" />
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7b033984306..750ef2db8a4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12499,6 +12499,8 @@ let
 
   ponymix = callPackage ../applications/audio/ponymix { };
 
+  portecle = callPackage ../applications/misc/portecle { };
+
   potrace = callPackage ../applications/graphics/potrace {};
 
   posterazor = callPackage ../applications/misc/posterazor { };
