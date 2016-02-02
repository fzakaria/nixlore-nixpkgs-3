From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] Add modello-maven, wagon-webdav
Date: Tue, 02 Feb 2016 15:15:47 +0000
Message-ID: <12770.patch.94be6d890d66@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/94be6d890d66984314335be976cda9c3d73a9b12
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/commons-io.nix  |  2 +
 pkgs/development/java-modules/maven-build.nix |  8 +--
 .../maven-remote-resources-plugin/default.nix | 34 +++++++++--
 .../modello-maven-plugin/default.nix          | 30 ++++++++++
 .../maven-plugins/wagon-webdav/default.nix    | 29 ++++++++++
 pkgs/development/java-modules/poms.nix        | 58 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  6 ++
 7 files changed, 141 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix

diff --git a/pkgs/development/java-modules/commons-io.nix b/pkgs/development/java-modules/commons-io.nix
index b5af4e2a6a2b..bc14dc6c4f1f 100644
--- a/pkgs/development/java-modules/commons-io.nix
+++ b/pkgs/development/java-modules/commons-io.nix
@@ -16,6 +16,8 @@ in mavenbuild rec {
 
   mavenDeps = [ apacheCommonsParent24 apacheParent9 mavenRemoteResources121 ];
 
+  m2Path = "/org/apache/commons/commons-io/2.2";
+
   meta = {
     homepage = http://commons.apache.org/proper/commons-io/;
     description = "Commons IO is a library of utilities to assist with developing IO functionality.";
diff --git a/pkgs/development/java-modules/maven-build.nix b/pkgs/development/java-modules/maven-build.nix
index c7f27fff7141..beba3a5a184c 100644
--- a/pkgs/development/java-modules/maven-build.nix
+++ b/pkgs/development/java-modules/maven-build.nix
@@ -1,18 +1,18 @@
 { stdenv, maven, rsync }:
-{ mavenDeps, src, name, meta }: 
+{ mavenDeps, src, name, meta, m2Path }:
 
 
 stdenv.mkDerivation rec {
-  inherit mavenDeps src name meta;
+  inherit mavenDeps src name meta m2Path;
 
   propagatedBuildInput = [ rsync maven ] ++ mavenDeps;
 
   buildPhase = ''
-    mkdir -p $out/m2
+    mkdir -p $out/m2/${m2Path}
     ${rsync}/bin/rsync -r -a ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/*") mavenDeps)} $out/m2
     echo "<settings><mirrors>\
     	<mirror><id>tmpm2</id><url>file://$out/m2</url><mirrorOf>*</mirrorOf></mirror></mirrors>\
     	<localRepository>$out/m2</localRepository></settings>" >> $out/m2/settings.xml
-    ${maven}/bin/mvn clean package -Dmaven.test.skip=true -gs $out/m2/settings.xml
+    ${maven}/bin/mvn clean install -X -Dmaven.test.skip=true -gs $out/m2/settings.xml
   '';
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
index 61d99e68e8a4..bbdfd54f1448 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -1,10 +1,11 @@
-{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven }:
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
 
+with pkgs.mavenPlugins;
 with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
 
 rec {
-  mavenRemoteResourcesGen = { name, src, mavenDeps}: mavenbuild rec {
-    inherit name src mavenDeps;
+  mavenRemoteResourcesGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
 
     meta = {
       homepage = https://maven.apache.org/plugins/maven-remote-resources-plugin/;
@@ -16,6 +17,28 @@ rec {
     };
   };
 
+  mavenRemoteResourcesAlpha6Jar = fetchmaven {
+    version = "1.0-alpha-6";
+    name = "maven-remote-resources-plugin";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6/maven-remote-resources-plugin-1.0-alpha-6.jar";
+      sha256 = "1193xrrxcy9xgva89vvarw65q3gskzpgj0ysw9qqvb65pa6fk2wr";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6";
+    m2File = "maven-remote-resources-plugin-1.0-alpha-6.jar";
+  };
+
+  mavenRemoteResourcesAlpha6 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.0-alpha-6";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.0-alpha-6/";
+      rev = 1723938;
+      sha256 = "1ri6bv79hvhdza6b5973gzw149rx611wcjvyvmz5n7ixkz9bplfa";
+    };
+    mavenDeps = [ apacheParent4 mavenParent5 mavenPlugins8 mavenRemoteResourcesAlpha6Jar modelloMavenPlugin10Alpha15 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6";
+  };
+
   mavenRemoteResources10 = mavenRemoteResourcesGen {
     name = "maven-remote-resources-plugin-1.0";
     src = fetchsvn {
@@ -23,7 +46,8 @@ rec {
       rev = 1723938;
       sha256 = "15zqzlmqvwp8w5q4y9jzgilm5jmrm3zr26zb24zxvv16wvj30jkc";
     };
-    mavenDeps = [ apacheParent4 mavenParent7 mavenPlugins10 ];
+    mavenDeps = [ apacheParent4 mavenParent7 mavenPlugins10 mavenRemoteResourcesAlpha6 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0";
   };
 
   mavenRemoteResources11 = mavenRemoteResourcesGen {
@@ -34,6 +58,7 @@ rec {
       sha256 = "0y8xq6w9nnssz988pjjnn6xplv694vw8swx80dlcfgmyxl29lsw6";
     };
     mavenDeps = [ apacheParent6 mavenParent13 mavenPlugins14 mavenRemoteResources10 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.1";
   };
 
   mavenRemoteResources121 = mavenRemoteResourcesGen {
@@ -44,6 +69,7 @@ rec {
       sha256 = "0f0v5qd4fbfg755dic78gymhqlf6pl7zfqs5d5cvhaagqf2as5j6";
     };
     mavenDeps = [ apacheParent9 mavenParent19 mavenPlugins19 mavenRemoteResources11 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1";
   };
 }
 
diff --git a/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix
new file mode 100644
index 000000000000..6d885b721841
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchgit, mavenbuild, fetchmaven, fetchurl, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  modelloMavenPluginGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://codehaus-plexus.github.io/modello/modello-maven-plugin/;
+      description = "This plugin makes use of the Modello project.";
+      license = stdenv.lib.licenses.mit;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  modelloMavenPlugin10Alpha15 = modelloMavenPluginGen {
+    name = "modello-maven-plugin-1.0-alpha-15";
+    src = fetchgit {
+      url = "git://github.com/codehaus-plexus/modello.git";
+      rev = "refs/tags/modello-1.0-alpha-15";
+      sha256 = "01k3lhb354b3b1y7wxizsxrpmygz8v614cj5y2g435ww65yfdwqv";
+    };
+    mavenDeps = [ wagonWebdav10beta2 ];
+    m2Path = "/org/codehaus/modello/modello-maven-plugin/1.0-alpha-15";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix b/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
new file mode 100644
index 000000000000..1ec833c6feb2
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchsvn, mavenbuild, fetchmaven, fetchurl, pkgs }:
+
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  wagonWebdavGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://maven.apache.org/wagon/wagon-providers/wagon-webdav-jackrabbit/;
+      description = "";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  wagonWebdav10beta2 = wagonWebdavGen {
+    name = "wagon-webdav-1.0-beta-2";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/wagon/tags/wagon-1.0-beta-2/wagon-providers/wagon-webdav/";
+      rev = 1723938;
+      sha256 = "0x8mpz9kwv1vd7kwz3fy7v8pidws6akcp8pspn69jjayn7g1dkws";
+    };
+    mavenDeps = [ apacheParent4 ];
+    m2Path = "/org/apache/maven/wagon/wagon-webdav/1.0-beta-2";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index f00d46790607..7032f13fd987 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -18,8 +18,8 @@ rec {
     name = "apache-parent";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/apache/4/apache-4.pom";
-      sha256 = "152iri0kbrxir93w23b31045gpvh3g9rc37gxya27sx8dfi274wy";    
-    };  
+      sha256 = "152iri0kbrxir93w23b31045gpvh3g9rc37gxya27sx8dfi274wy";
+    };
     m2Path = "org/apache/apache/4";
     m2File = "apache-4.pom";
   };
@@ -29,8 +29,8 @@ rec {
     name = "apache-parent";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/apache/6/apache-6.pom";
-      sha256 = "1csvz8bb2l6fk5ks4gqj0mjmiaczb010km0b5lv0rx0kdq4vbv8j";    
-    };  
+      sha256 = "1csvz8bb2l6fk5ks4gqj0mjmiaczb010km0b5lv0rx0kdq4vbv8j";
+    };
     m2Path = "org/apache/apache/6";
     m2File = "apache-6.pom";
   };
@@ -40,19 +40,30 @@ rec {
     name = "apache-parent";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/apache/9/apache-9.pom";
-      sha256 = "1p8qrz7swd6ylwfiv6x4kr3gip6sy2vca8xwydlxm3kwah5fcij9";    
-    };  
+      sha256 = "1p8qrz7swd6ylwfiv6x4kr3gip6sy2vca8xwydlxm3kwah5fcij9";
+    };
     m2Path = "org/apache/apache/9";
     m2File = "apache-9.pom";
   };
 
+  mavenParent5 = fetchmaven {
+    version = 5;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-5/pom.xml";
+      sha256 = "10wj48s4n0ir61apmsq1s94sixh3azknpky5nh6vwihs5v32srld";
+    };
+    m2Path = "org/apache/maven/maven-parent/5";
+    m2File = "maven-parent-5.pom";
+  };
+
   mavenParent7 = fetchmaven {
     version = 7;
     name = "maven-parent";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-7/pom.xml";
-      sha256 = "10wj48s4n0ir61apmsq1s94sixh3azknpky5nh6vwihs5v32srld";    
-    };  
+      sha256 = "10wj48s4n0ir61apmsq1s94sixh3azknpky5nh6vwihs5v32srld";
+    };
     m2Path = "org/apache/maven/maven-parent/7";
     m2File = "maven-parent-7.pom";
   };
@@ -62,8 +73,8 @@ rec {
     name = "maven-parent";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-13/pom.xml";
-      sha256 = "1nmavqw81ayv1bcyvkhckc3a46n678b1p039pf1iwvrch6n2pl3j";    
-    };  
+      sha256 = "1nmavqw81ayv1bcyvkhckc3a46n678b1p039pf1iwvrch6n2pl3j";
+    };
     m2Path = "org/apache/maven/maven-parent/13";
     m2File = "maven-parent-13.pom";
   };
@@ -73,19 +84,30 @@ rec {
     name = "maven-parent";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-19/pom.xml";
-      sha256 = "0v40bkhd3d0fbg5hpnc83fgj55999zgdnl2b8rjjc4ihc0gqzdlz";    
-    };  
+      sha256 = "0v40bkhd3d0fbg5hpnc83fgj55999zgdnl2b8rjjc4ihc0gqzdlz";
+    };
     m2Path = "org/apache/maven/maven-parent/19";
     m2File = "maven-parent-19.pom";
   };
 
+  mavenPlugins8 = fetchmaven {
+    version = 8;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-8/maven-plugins-8.pom";
+      sha256 = "1lrwyib23yqx4qxq5hh73mx48v31r41sfvvyxr4gqw4hfcjrs68d";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/8";
+    m2File = "maven-plugins-8.pom";
+  };
+
   mavenPlugins10 = fetchmaven {
     version = 10;
     name = "maven-plugins";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-10/pom.xml";
-      sha256 = "1c8910564w0wvyjrbqf95zygifqpx1dxx2gl44642wpb2hyj3p10";    
-    };  
+      sha256 = "1c8910564w0wvyjrbqf95zygifqpx1dxx2gl44642wpb2hyj3p10";
+    };
     m2Path = "org/apache/maven/plugins/maven-plugins/10";
     m2File = "maven-plugins-10.pom";
   };
@@ -95,8 +117,8 @@ rec {
     name = "maven-plugins";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-14/pom.xml";
-      sha256 = "1p3w14rm6fpw5cnapdm7p8x3l5wk6xblqx5jib4pbdx2nd0h4bn5";    
-    };  
+      sha256 = "1p3w14rm6fpw5cnapdm7p8x3l5wk6xblqx5jib4pbdx2nd0h4bn5";
+    };
     m2Path = "org/apache/maven/plugins/maven-plugins/14";
     m2File = "maven-plugins-14.pom";
   };
@@ -106,8 +128,8 @@ rec {
     name = "maven-plugins";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-19/pom.xml";
-      sha256 = "1jk2wlwnbhw1s6rqgx23r8zk9mqspfvcq4dr0fkrq2hyi1kcn0ic";    
-    };  
+      sha256 = "1jk2wlwnbhw1s6rqgx23r8zk9mqspfvcq4dr0fkrq2hyi1kcn0ic";
+    };
     m2Path = "org/apache/maven/plugins/maven-plugins/19";
     m2File = "maven-plugins-19.pom";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ab498340c4e..d37ae1bfe1c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4299,6 +4299,12 @@ let
     mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
     mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
+
+    modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
+    modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
+
+    wagonWebdavGen = callPackage ../development/java-modules/maven-plugins/wagon-webdav { };
+    wagonWebdav10beta2 = self.mavenPlugins.wagonWebdavGen.wagonWebdav10beta2;
   };
 
   jikes = callPackage ../development/compilers/jikes { };
