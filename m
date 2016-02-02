From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] Add maven-remote-resource-plugin versions, parent poms, starting to build commons-io
Date: Tue, 02 Feb 2016 15:15:46 +0000
Message-ID: <12770.patch.81515ff5942b@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/81515ff5942b541d9c472a50b56948d6938e3eab
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/commons-io.nix  |  28 +++++
 .../maven-remote-resources-plugin/default.nix |  49 ++++++++
 pkgs/development/java-modules/poms.nix        | 114 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  15 +++
 4 files changed, 206 insertions(+)
 create mode 100644 pkgs/development/java-modules/commons-io.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
 create mode 100644 pkgs/development/java-modules/poms.nix

diff --git a/pkgs/development/java-modules/commons-io.nix b/pkgs/development/java-modules/commons-io.nix
new file mode 100644
index 000000000000..b5af4e2a6a2b
--- /dev/null
+++ b/pkgs/development/java-modules/commons-io.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchsvn, fetchurl, maven, fetchmaven, rsync, mavenbuild, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ./poms.nix { inherit fetchurl; inherit fetchmaven; };
+  
+let
+  version = "2.2";
+in mavenbuild rec {
+  name = "commons-io-${version}";
+
+  src = fetchsvn {
+    url = "http://svn.apache.org/repos/asf/commons/proper/io/tags/${version}/";
+    rev = 1723881;
+    sha256 = "19yj3wwrb8jkfxvy2c0y84aj70gvrd5k664yxzs66xd64is4nz27";
+  };
+
+  mavenDeps = [ apacheCommonsParent24 apacheParent9 mavenRemoteResources121 ];
+
+  meta = {
+    homepage = http://commons.apache.org/proper/commons-io/;
+    description = "Commons IO is a library of utilities to assist with developing IO functionality.";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers;
+      [ nequissimus ];
+  };
+}
+
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
new file mode 100644
index 000000000000..61d99e68e8a4
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven }:
+
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenRemoteResourcesGen = { name, src, mavenDeps}: mavenbuild rec {
+    inherit name src mavenDeps;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-remote-resources-plugin/;
+      description = "Retrieve JARs of resources from remote repositories, process those resources, and incorporate them into JARs you build with Maven.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenRemoteResources10 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.0";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.0/";
+      rev = 1723938;
+      sha256 = "15zqzlmqvwp8w5q4y9jzgilm5jmrm3zr26zb24zxvv16wvj30jkc";
+    };
+    mavenDeps = [ apacheParent4 mavenParent7 mavenPlugins10 ];
+  };
+
+  mavenRemoteResources11 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.1/";
+      rev = 1723938;
+      sha256 = "0y8xq6w9nnssz988pjjnn6xplv694vw8swx80dlcfgmyxl29lsw6";
+    };
+    mavenDeps = [ apacheParent6 mavenParent13 mavenPlugins14 mavenRemoteResources10 ];
+  };
+
+  mavenRemoteResources121 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.2.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.2.1/";
+      rev = 1723938;
+      sha256 = "0f0v5qd4fbfg755dic78gymhqlf6pl7zfqs5d5cvhaagqf2as5j6";
+    };
+    mavenDeps = [ apacheParent9 mavenParent19 mavenPlugins19 mavenRemoteResources11 ];
+  };
+}
+
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
new file mode 100644
index 000000000000..f00d46790607
--- /dev/null
+++ b/pkgs/development/java-modules/poms.nix
@@ -0,0 +1,114 @@
+{ fetchmaven, fetchurl }:
+
+
+rec {
+  apacheCommonsParent24 = fetchmaven {
+    version = "24";
+    name = "commons-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/commons/proper/commons-parent/tags/commons-parent-24/pom.xml";
+      sha256 = "1x47bsd0sbgj7310k3prqix6qa0zk49rvg20sy0hlvvcf4hj9mnx";
+    };
+    m2Path = "org/apache/commons/commons-parent/24";
+    m2File = "commons-parent-24.pom";
+  };
+
+  apacheParent4 = fetchmaven {
+    version = 4;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/4/apache-4.pom";
+      sha256 = "152iri0kbrxir93w23b31045gpvh3g9rc37gxya27sx8dfi274wy";    
+    };  
+    m2Path = "org/apache/apache/4";
+    m2File = "apache-4.pom";
+  };
+
+  apacheParent6 = fetchmaven {
+    version = 6;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/6/apache-6.pom";
+      sha256 = "1csvz8bb2l6fk5ks4gqj0mjmiaczb010km0b5lv0rx0kdq4vbv8j";    
+    };  
+    m2Path = "org/apache/apache/6";
+    m2File = "apache-6.pom";
+  };
+
+  apacheParent9 = fetchmaven {
+    version = 9;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/9/apache-9.pom";
+      sha256 = "1p8qrz7swd6ylwfiv6x4kr3gip6sy2vca8xwydlxm3kwah5fcij9";    
+    };  
+    m2Path = "org/apache/apache/9";
+    m2File = "apache-9.pom";
+  };
+
+  mavenParent7 = fetchmaven {
+    version = 7;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-7/pom.xml";
+      sha256 = "10wj48s4n0ir61apmsq1s94sixh3azknpky5nh6vwihs5v32srld";    
+    };  
+    m2Path = "org/apache/maven/maven-parent/7";
+    m2File = "maven-parent-7.pom";
+  };
+
+  mavenParent13 = fetchmaven {
+    version = 13;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-13/pom.xml";
+      sha256 = "1nmavqw81ayv1bcyvkhckc3a46n678b1p039pf1iwvrch6n2pl3j";    
+    };  
+    m2Path = "org/apache/maven/maven-parent/13";
+    m2File = "maven-parent-13.pom";
+  };
+
+  mavenParent19 = fetchmaven {
+    version = 19;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-19/pom.xml";
+      sha256 = "0v40bkhd3d0fbg5hpnc83fgj55999zgdnl2b8rjjc4ihc0gqzdlz";    
+    };  
+    m2Path = "org/apache/maven/maven-parent/19";
+    m2File = "maven-parent-19.pom";
+  };
+
+  mavenPlugins10 = fetchmaven {
+    version = 10;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-10/pom.xml";
+      sha256 = "1c8910564w0wvyjrbqf95zygifqpx1dxx2gl44642wpb2hyj3p10";    
+    };  
+    m2Path = "org/apache/maven/plugins/maven-plugins/10";
+    m2File = "maven-plugins-10.pom";
+  };
+
+  mavenPlugins14 = fetchmaven {
+    version = 14;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-14/pom.xml";
+      sha256 = "1p3w14rm6fpw5cnapdm7p8x3l5wk6xblqx5jib4pbdx2nd0h4bn5";    
+    };  
+    m2Path = "org/apache/maven/plugins/maven-plugins/14";
+    m2File = "maven-plugins-14.pom";
+  };
+
+  mavenPlugins19 = fetchmaven {
+    version = 19;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-19/pom.xml";
+      sha256 = "1jk2wlwnbhw1s6rqgx23r8zk9mqspfvcq4dr0fkrq2hyi1kcn0ic";    
+    };  
+    m2Path = "org/apache/maven/plugins/maven-plugins/19";
+    m2File = "maven-plugins-19.pom";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3af2c29f034b..5ab498340c4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -332,6 +332,8 @@ let
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
+  fetchmaven = callPackage ../development/java-modules/m2install.nix { };
+
   fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or {});
 
   packer = callPackage ../development/tools/packer { };
@@ -424,6 +426,8 @@ let
       inherit kernel rootModules allowMissing;
     };
 
+  mavenbuild = callPackage ../development/java-modules/maven-build.nix { };
+
   pathsFromGraph = ../build-support/kernel/paths-from-graph.pl;
 
   srcOnly = args: callPackage ../build-support/src-only args;
@@ -4286,6 +4290,17 @@ let
     (if pluginSupport then appendToName "with-plugin" else x: x)
       (callPackage ../development/compilers/oraclejdk/jdk8psu-linux.nix { inherit installjdk; });
 
+  javaPackages = {
+    commonsIo = callPackage ../development/java-modules/commons-io.nix {};
+  };
+
+  mavenPlugins = {
+    mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
+    mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
+    mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
+    mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
+  };
+
   jikes = callPackage ../development/compilers/jikes { };
 
   julia = callPackage ../development/compilers/julia {
