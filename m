From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] Add maven clean
Date: Tue, 02 Feb 2016 15:15:49 +0000
Message-ID: <12770.patch.cab6d6cf2ce2@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/cab6d6cf2ce2c768a3c9c9c9efbe5b6792ef7630
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/default.nix            | 30 ++++++++
 .../maven-remote-resources-plugin/default.nix | 12 +++
 .../maven-plugins/wagon-webdav/default.nix    |  5 +-
 pkgs/development/java-modules/poms.nix        | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 5 files changed, 126 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
new file mode 100644
index 000000000000..0e7fd589caf6
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenCleanGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-clean-plugin/;
+      description = "The Clean Plugin is used when you want to remove files generated at build-time in a project's directory.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenClean25 = mavenCleanGen {
+    name = "maven-clean-plugin-2.5";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-clean-plugin-2.5/";
+      rev = 1724719;
+      sha256 = "1cq1cy6jwc89k3wr3gnpvgxh8rvslssk5bm28wbb1i5cydfk6rid";
+    };
+    mavenDeps = [  apacheParent10 mavenParent21 mavenPlugins22 mavenRemoteResources121Jar ];
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.5";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
index bbdfd54f1448..c7ed9f16048f 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -17,6 +17,7 @@ rec {
     };
   };
 
+  # We need the JARs directly for bootstrapping
   mavenRemoteResourcesAlpha6Jar = fetchmaven {
     version = "1.0-alpha-6";
     name = "maven-remote-resources-plugin";
@@ -28,6 +29,17 @@ rec {
     m2File = "maven-remote-resources-plugin-1.0-alpha-6.jar";
   };
 
+  mavenRemoteResources121Jar = fetchmaven {
+    version = "1.2.1";
+    name = "maven-remote-resources-plugin";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1/maven-remote-resources-plugin-1.2.1.jar";
+      sha256 = "1kw6s4znp52q2y1l9k6wn6vxmcs9xas4mnmd748lhily9hanmi95";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1";
+    m2File = "maven-remote-resources-plugin-1.2.1.jar";
+  };
+
   mavenRemoteResourcesAlpha6 = mavenRemoteResourcesGen {
     name = "maven-remote-resources-plugin-1.0-alpha-6";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix b/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
index 340e45802339..ca34883f5a34 100644
--- a/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, fetchsvn, mavenbuild, fetchmaven, fetchurl }:
+{ stdenv, fetchsvn, mavenbuild, fetchmaven, fetchurl, pkgs }:
 
+with pkgs.mavenPlugins;
 with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
 
 rec {
@@ -23,7 +24,7 @@ rec {
       rev = 1723938;
       sha256 = "0x8mpz9kwv1vd7kwz3fy7v8pidws6akcp8pspn69jjayn7g1dkws";
     };
-    mavenDeps = [ apacheParent4 ];
+    mavenDeps = [ apacheParent3 apacheParent4 mavenClean25 mavenParent4 wagon10beta2 wagonProviders10beta2 ];
     m2Path = "/org/apache/maven/wagon/wagon-webdav/1.0-beta-2";
   };
 }
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index b95f732a047b..fbd78a6dfdce 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -13,6 +13,17 @@ rec {
     m2File = "commons-parent-24.pom";
   };
 
+  apacheParent3 = fetchmaven {
+    version = 3;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/3/apache-3.pom";
+      sha256 = "03m2hw8lmc4d600wwbmmfngv240639daaxskgssnxampnjpm0g1r";
+    };
+    m2Path = "org/apache/apache/3";
+    m2File = "apache-3.pom";
+  };
+
   apacheParent4 = fetchmaven {
     version = 4;
     name = "apache-parent";
@@ -46,6 +57,28 @@ rec {
     m2File = "apache-9.pom";
   };
 
+  apacheParent10 = fetchmaven {
+    version = 10;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/10/apache-10.pom";
+      sha256 = "1yfsi68mca0i91cswnpanswmqb67cw1sc9d4s35sybc5fb7fwbw0";
+    };
+    m2Path = "org/apache/apache/10";
+    m2File = "apache-10.pom";
+  };
+
+  mavenParent4 = fetchmaven {
+    version = 4;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-5/pom.xml";
+      sha256 = "0l5xcmkk0h3r47lpdny9a9zd5w0v48pk702kqhimh5bkj4i2lz2x";
+    };
+    m2Path = "org/apache/maven/maven-parent/4";
+    m2File = "maven-parent-4.pom";
+  };
+
   mavenParent5 = fetchmaven {
     version = 5;
     name = "maven-parent";
@@ -90,6 +123,17 @@ rec {
     m2File = "maven-parent-19.pom";
   };
 
+  mavenParent21 = fetchmaven {
+    version = 21;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-21/pom.xml";
+      sha256 = "13nvx45d1maqxgkijmhsq7lh365ng0gyykjnawdpsc7a264syigw";
+    };
+    m2Path = "org/apache/maven/maven-parent/21";
+    m2File = "maven-parent-21.pom";
+  };
+
   mavenPlugins8 = fetchmaven {
     version = 8;
     name = "maven-plugins";
@@ -133,4 +177,37 @@ rec {
     m2Path = "org/apache/maven/plugins/maven-plugins/19";
     m2File = "maven-plugins-19.pom";
   };
+
+  mavenPlugins22 = fetchmaven {
+    version = 22;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-22/pom.xml";
+      sha256 = "0c0njhgda8njvb7qygdminqsywjb2c79nm3h2md4zlrivnxh7lrl";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/22";
+    m2File = "maven-plugins-22.pom";
+  };
+
+  wagon10beta2 = fetchmaven {
+    version = "1.0-beta2";
+    name = "wagon";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/wagon/tags/wagon-1.0-beta-2/pom.xml";
+      sha256 = "1yssnc8w2xyak11qnm5xbwl79haxmcspm1l8k1a49v20bg4jrnpc";
+    };
+    m2Path = "org/apache/maven/wagon/wagon/1.0-beta-2";
+    m2File = "wagon-1.0-beta-2.pom";
+  };
+
+  wagonProviders10beta2 = fetchmaven {
+    version = "1.0-beta2";
+    name = "wagon-providers";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/wagon/tags/wagon-1.0-beta-2/wagon-providers/pom.xml";
+      sha256 = "1q4lj4w9xp2g9z8745836n69d5w74y8qk47vb6c59hzm159fbqmj";
+    };
+    m2Path = "org/apache/maven/wagon/wagon-providers/1.0-beta-2";
+    m2File = "wagon-providers-1.0-beta-2.pom";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d37ae1bfe1c6..600c2102109b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4295,10 +4295,14 @@ let
   };
 
   mavenPlugins = {
+    mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
+    mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
+
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
     mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
     mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
+    mavenRemoteResources121Jar = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121Jar;
 
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
