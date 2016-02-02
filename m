From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] More progress, added maven-resources-plugin
Date: Tue, 02 Feb 2016 15:15:59 +0000
Message-ID: <12770.patch.76cfb91d1bf2@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/76cfb91d1bf2718486ab0387202ffbb8e43b3aca
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/bootstrap.nix          | 11 +++
 .../maven-clean-plugin/default.nix            | 13 ++-
 .../maven-enforcer-plugin/bootstrap.nix       | 33 +++++++
 .../maven-plugin-plugin/bootstrap.nix         | 25 ++++++
 .../maven-plugin-plugin/default.nix           | 33 +++++++
 .../maven-remote-resources-plugin/default.nix | 29 +++++-
 .../maven-resources-plugin/default.nix        | 41 +++++++++
 .../modello-maven-plugin/default.nix          | 13 ++-
 pkgs/development/java-modules/poms.nix        | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 23 ++++-
 10 files changed, 302 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
index 46d0e06c997a..22888312db51 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
@@ -1,6 +1,17 @@
 { fetchmaven, fetchurl }:
 
 rec {
+  mavenClean23Jar = fetchmaven {
+    version = "2.3";
+    name = "bootstrap-maven-clean-plugin-jar-2.3";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.3/maven-clean-plugin-2.3.jar";
+      sha256 = "1sq599x3ki8sakfx5sby6yaxjvv4aawbksp9lnj3chyv36cha000";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.3";
+    m2File = "maven-clean-plugin-2.3.jar";
+  };
+
   mavenClean241Jar = fetchmaven {
     version = "2.4.1";
     name = "bootstrap-maven-clean-plugin-jar-2.4.1";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
index 0e16487ba736..16125f5c14a5 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0j01zbrrk7b2qaismgdazmgrcwyyv0ni2cc46awbgal9pcx54bqa";
     };
-    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenRemoteResourcesAlpha6Jar apacheParent4 mavenParent7 mavenPlugins10 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenRemoteResources10alpha6Jar apacheParent4 mavenParent7 mavenPlugins10 mavenResources26 ];
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.2";
   };
 
@@ -39,6 +39,17 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.3";
   };
 
+  mavenClean24 = mavenCleanGen {
+    name = "maven-clean-plugin-2.4";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-clean-plugin-2.4/";
+      rev = 1724719;
+      sha256 = "0a28nx3ys0r13sm0czvlrz5qn87i9vbn4kpxd18n04bfj3yh5vz0";
+    };
+    mavenDeps = [ bootstrapMavenClean23Jar bootstrapMavenEnforcer10beta1Jar bootstrapMavenPlugin251Jar bootstrapMavenRemoteResources10Jar apacheParent6 mavenParent15 mavenPlugins16 mavenResources23 ];
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4";
+  };
+
   mavenClean25 = mavenCleanGen {
     name = "maven-clean-plugin-2.5";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
index cebdef8bfeb9..72970c2c2729 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
@@ -1,6 +1,28 @@
 { fetchmaven, fetchurl }:
 
 rec {
+  mavenEnforcer10alpha4Jar = fetchmaven {
+    version = "1.0-alpha-4";
+    name = "bootstrap-maven-enforcer-plugin-jar-1.0-alpha-4";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0-alpha-4/maven-enforcer-plugin-1.0-alpha-4.jar";
+      sha256 = "1b51r58z5725c9azbb8xz7rfjldzivc66b59x3rs31bf2l4zqg7c";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0-alpha-4";
+    m2File = "maven-enforcer-plugin-1.0-alpha-4.jar";
+  };
+
+  mavenEnforcer10beta1Jar = fetchmaven {
+    version = "1.0-beta-1";
+    name = "bootstrap-maven-enforcer-plugin-jar-1.0-beta-1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0-beta-1/maven-enforcer-plugin-1.0-beta-1.jar";
+      sha256 = "0gzas0idr84xbfd9mgwvj689nrnwpqm30p4vih7b2fpwqyq3pknd";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0-beta-1";
+    m2File = "maven-enforcer-plugin-1.0-beta-1.jar";
+  };
+
   mavenEnforcer10Jar = fetchmaven {
     version = "1.0";
     name = "bootstrap-maven-enforcer-plugin-jar-1.0";
@@ -22,4 +44,15 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0";
     m2File = "maven-enforcer-plugin-1.0.pom";
   };
+
+  mavenEnforcer101Jar = fetchmaven {
+    version = "1.0.1";
+    name = "bootstrap-maven-enforcer-plugin-jar-1.0.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0.1/maven-enforcer-plugin-1.0.1.jar";
+      sha256 = "11cjlz0clnimrlyhrg6a21vw4hwjq3biplffmj3m3y7mwy5yvbyf";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0.1";
+    m2File = "maven-enforcer-plugin-1.0.1.jar";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
new file mode 100644
index 000000000000..66cdfbe8d038
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
@@ -0,0 +1,25 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenPlugin251Jar = fetchmaven {
+    version = "2.5.1";
+    name = "bootstrap-maven-plugin-plugin-jar-2.5.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/2.5.1/maven-plugin-plugin-2.5.1.jar";
+      sha256 = "1af5r4da4fz3rdplqhbqh1s9z6k7bwlvpprfvva41122dlg6ylfm";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.5.1";
+    m2File = "maven-plugin-plugin-2.5.1.jar";
+  };
+
+  mavenPlugin26Jar = fetchmaven {
+    version = "2.6";
+    name = "bootstrap-maven-plugin-plugin-jar-2.6";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/2.6/maven-plugin-plugin-2.6.jar";
+      sha256 = "14ffbjm78f9l0sbxm854922jv987fcwd3lblcg6vcg8kqqsqqbi2";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.6";
+    m2File = "maven-plugin-plugin-2.6.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
index 5eb6369d4040..1167d2a53f0d 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
@@ -17,6 +17,17 @@ rec {
     };
   };
 
+  mavenPlugin243 = mavenPluginGen {
+    name = "maven-plugin-plugin-2.4.3";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-2.4.3/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "0yx91zi781327jx8vlhc330496rjii8lhsaf90chdfply1hz64ma";
+    };
+    mavenDeps = [ apacheParent4 mavenParent8 mavenPlugins11 mavenRemoteResources10beta2 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.4.3";
+  };
+
   mavenPlugin251 = mavenPluginGen {
     name = "maven-plugin-plugin-2.5.1";
     src = fetchsvn {
@@ -38,4 +49,26 @@ rec {
     mavenDeps = [ apacheParent9 bootstrapMavenEnforcer10Jar bootstrapMavenRemoteResources11Jar mavenParent16 mavenPlugin251 mavenPlugins17 ];
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.6";
   };
+
+  mavenPlugin27 = mavenPluginGen {
+    name = "maven-plugin-plugin-2.7";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-2.7/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "16jbj29f4q7z83664qn5l1z8ix85srgpsf6kxrs7fdhz6dybx4fn";
+    };
+    mavenDeps = [ bootstrapMavenEnforcer10Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar apacheParent9 mavenParent16 mavenPlugins18 modelloMavenPlugin141 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.7";
+  };
+
+  mavenPlugin28 = mavenPluginGen {
+    name = "maven-plugin-plugin-2.8";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-2.8/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "1f7sysy7zng22mz4rqj1s4dm0viidlnj6adcc5rg37drqa7yn4wn";
+    };
+    mavenDeps = [ bootstrapMavenEnforcer10Jar bootstrapMavenRemoteResources11Jar apacheParent9 mavenParent19 mavenPlugin27 mavenPlugins20 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.8";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
index 24e46724bb3f..a61cd923bec0 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -17,17 +17,28 @@ rec {
     };
   };
 
-  mavenRemoteResourcesAlpha6 = mavenRemoteResourcesGen {
+  mavenRemoteResources10alpha6 = mavenRemoteResourcesGen {
     name = "maven-remote-resources-plugin-1.0-alpha-6";
     src = fetchsvn {
       url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.0-alpha-6/";
       rev = 1723938;
       sha256 = "1ri6bv79hvhdza6b5973gzw149rx611wcjvyvmz5n7ixkz9bplfa";
     };
-    mavenDeps = [ apacheParent4 mavenParent5 mavenPlugins8 bootstrapMavenRemoteResourcesAlpha6Jar modelloMavenPlugin10Alpha15 ];
+    mavenDeps = [ apacheParent4 mavenParent5 mavenPlugins8 bootstrapMavenRemoteResources10alpha6Jar modelloMavenPlugin10Alpha15 ];
     m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6";
   };
 
+  mavenRemoteResources10beta2 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.0-beta-2";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.0-beta-2/";
+      rev = 1723938;
+      sha256 = "03ndkaglcr50jh9pj8587q17kjb13nd7097r05mxykh07ap906c1";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources10alpha6Jar apacheParent4 mavenParent7 mavenPlugins10 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-beta-2";
+  };
+
   mavenRemoteResources10 = mavenRemoteResourcesGen {
     name = "maven-remote-resources-plugin-1.0";
     src = fetchsvn {
@@ -35,7 +46,7 @@ rec {
       rev = 1723938;
       sha256 = "15zqzlmqvwp8w5q4y9jzgilm5jmrm3zr26zb24zxvv16wvj30jkc";
     };
-    mavenDeps = [ apacheParent4 mavenParent7 mavenPlugins10 mavenRemoteResourcesAlpha6 ];
+    mavenDeps = [ apacheParent4 mavenParent7 mavenPlugins10 mavenRemoteResources10alpha6 ];
     m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0";
   };
 
@@ -60,5 +71,15 @@ rec {
     mavenDeps = [ apacheParent9 mavenParent19 mavenPlugins19 mavenRemoteResources11 ];
     m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1";
   };
-}
 
+  mavenRemoteResources13 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.3";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.3/";
+      rev = 1723938;
+      sha256 = "1sl6dl6j2i6yxd11y55164ciq48c6qddjibi3198kpv6h0lr30rv";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources121Jar bootstrapMavenEnforcer101Jar apacheParent10 mavenParent21 mavenPlugin28 mavenPlugins22 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.3";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix
new file mode 100644
index 000000000000..079df8bfa021
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenResourcesGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-resources-plugin/;
+      description = "The Resources Plugin handles the copying of project resources to the output directory. There are two different kinds of resources: main resources and test resources. The difference is that the main resources are the resources associated to the main source code while the test resources are associated to the test source code.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenResources23 = mavenResourcesGen {
+    name = "maven-resources-plugin-2.3";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-resources-plugin-2.3/";
+      rev = 1723938;
+      sha256 = "1rcxgifcmmk01y3ra3xk29da1jsziqj66r6garwp34y05af7ascm";
+    };
+    mavenDeps = [ bootstrapMavenEnforcer10alpha4Jar bootstrapMavenRemoteResources10Jar apacheParent4 mavenParent9 mavenPlugin243 mavenPlugins12 ];
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.3";
+  };
+
+  mavenResources26 = mavenResourcesGen {
+    name = "maven-resources-plugin-2.6";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-resources-plugin-2.6/";
+      rev = 1723938;
+      sha256 = "05awkb89kc74bslnqls851idw6shv249pcj287b5g59xkk5bv0si";
+    };
+    mavenDeps = [ apacheParent11 mavenParent22 mavenPlugins23 mavenRemoteResources13 ];
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.6";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix
index 6d885b721841..9c1abfeaf0cf 100644
--- a/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/default.nix
@@ -27,4 +27,15 @@ rec {
     mavenDeps = [ wagonWebdav10beta2 ];
     m2Path = "/org/codehaus/modello/modello-maven-plugin/1.0-alpha-15";
   };
-}
\ No newline at end of file
+
+  modelloMavenPlugin141 = modelloMavenPluginGen {
+    name = "modello-maven-plugin-1.4.1";
+    src = fetchgit {
+      url = "git://github.com/codehaus-plexus/modello.git";
+      rev = "refs/tags/modello-1.4.1";
+      sha256 = "0nxdgh98cr353dmr2y09d2wqvbkgihi39rznn7vb75qw9aq7mi5j";
+    };
+    mavenDeps = [ mavenClean24 ];
+    m2Path = "/org/codehaus/modello/modello-maven-plugin/1.4.1";
+  };
+}
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 932368e4c4b3..f3c35ae3b2b0 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -90,6 +90,17 @@ rec {
     m2File = "apache-10.pom";
   };
 
+  apacheParent11 = fetchmaven {
+    version = 11;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/11/apache-11.pom";
+      sha256 = "0yr9142xp9myaa361ma349bcrnb4hz2f7sa1cimi3n21vfnvakws";
+    };
+    m2Path = "org/apache/apache/11";
+    m2File = "apache-11.pom";
+  };
+
   mavenEnforcerParent10Pom = fetchmaven {
     version = "1.0";
     name = "maven-enforcer";
@@ -134,6 +145,17 @@ rec {
     m2File = "maven-parent-7.pom";
   };
 
+  mavenParent8 = fetchmaven {
+    version = 8;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-8/pom.xml";
+      sha256 = "0z3kyqsscrfqzs46iaxcnla52gx4dx85bhpnajlq2mrw7c7ldagi";
+    };
+    m2Path = "org/apache/maven/maven-parent/8";
+    m2File = "maven-parent-8.pom";
+  };
+
   mavenParent9 = fetchmaven {
     version = 9;
     name = "maven-parent";
@@ -167,6 +189,17 @@ rec {
     m2File = "maven-parent-13.pom";
   };
 
+  mavenParent15 = fetchmaven {
+    version = 15;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-15/pom.xml";
+      sha256 = "13kjd2xzfghf6kjsj755gdfy10x6vsj9gdn6gy0y3px2ga2nkjgn";
+    };
+    m2Path = "org/apache/maven/maven-parent/15";
+    m2File = "maven-parent-15.pom";
+  };
+
   mavenParent16 = fetchmaven {
     version = 16;
     name = "maven-parent";
@@ -211,6 +244,17 @@ rec {
     m2File = "maven-parent-21.pom";
   };
 
+  mavenParent22 = fetchmaven {
+    version = 22;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-22/pom.xml";
+      sha256 = "16mpmp92r6398rgs75lfpcf3dhsv6bjgxz8qxfs9h1h732bl0nhn";
+    };
+    m2Path = "org/apache/maven/maven-parent/22";
+    m2File = "maven-parent-22.pom";
+  };
+
   mavenPlugins8 = fetchmaven {
     version = 8;
     name = "maven-plugins";
@@ -233,6 +277,17 @@ rec {
     m2File = "maven-plugins-10.pom";
   };
 
+  mavenPlugins11 = fetchmaven {
+    version = 11;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-11/pom.xml";
+      sha256 = "0rmvx46sil9jzn65rlhdp8yv8vvjbcs9iw8aj7f3qlxyiqj48pqh";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/11";
+    m2File = "maven-plugins-11.pom";
+  };
+
   mavenPlugins12 = fetchmaven {
     version = 12;
     name = "maven-plugins";
@@ -255,6 +310,17 @@ rec {
     m2File = "maven-plugins-14.pom";
   };
 
+  mavenPlugins16 = fetchmaven {
+    version = 16;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-16/pom.xml";
+      sha256 = "1ly8zjk2y1zh5ykgvvdivnnlf9hpx5nc3xl7mwjxcgycq90rckjz";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/16";
+    m2File = "maven-plugins-16.pom";
+  };
+
   mavenPlugins17 = fetchmaven {
     version = 17;
     name = "maven-plugins";
@@ -288,6 +354,17 @@ rec {
     m2File = "maven-plugins-19.pom";
   };
 
+  mavenPlugins20 = fetchmaven {
+    version = 20;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-20/pom.xml";
+      sha256 = "1kgzlhhhqc04hp9gh8riy28zk0yhqvfkf9gj96yx94l9611ss6bp";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/20";
+    m2File = "maven-plugins-20.pom";
+  };
+
   mavenPlugins22 = fetchmaven {
     version = 22;
     name = "maven-plugins";
@@ -299,6 +376,17 @@ rec {
     m2File = "maven-plugins-22.pom";
   };
 
+  mavenPlugins23 = fetchmaven {
+    version = 23;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-23/pom.xml";
+      sha256 = "1kir8ray9ndiawf4sdls1i38z9x1v105is5gzk477a0nsp3i0xz0";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/23";
+    m2File = "maven-plugins-23.pom";
+  };
+
   wagon10beta2 = fetchmaven {
     version = "1.0-beta2";
     name = "wagon";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab3a9b82cf36..ca4a9cf34b87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4316,16 +4316,24 @@ let
 
   mavenPlugins = {
     bootstrapMavenClean = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix { };
+    bootstrapMavenClean23Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean23Jar;
     bootstrapMavenClean241Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean241Jar;
     bootstrapMavenClean241Pom = self.mavenPlugins.bootstrapMavenClean.mavenClean241Pom;
     bootstrapMavenClean25Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean25Jar;
 
     bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
+    bootstrapMavenEnforcer10alpha4Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10alpha4Jar;
+    bootstrapMavenEnforcer10beta1Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10beta1Jar;
     bootstrapMavenEnforcer10Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10Jar;
     bootstrapMavenEnforcer10Pom = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10Pom;
+    bootstrapMavenEnforcer101Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer101Jar;
+
+    bootstrapMavenPlugin = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix { };
+    bootstrapMavenPlugin251Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin251Jar;
+    bootstrapMavenPlugin26Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin26Jar;
 
     bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
-    bootstrapMavenRemoteResourcesAlpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
+    bootstrapMavenRemoteResources10alpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
     bootstrapMavenRemoteResources10Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources10Jar;
     bootstrapMavenRemoteResources11Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Jar;
     bootstrapMavenRemoteResources11Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Pom;
@@ -4335,6 +4343,7 @@ let
     mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
     mavenClean22 = self.mavenPlugins.mavenCleanGen.mavenClean22;
     mavenClean23 = self.mavenPlugins.mavenCleanGen.mavenClean23;
+    mavenClean24 = self.mavenPlugins.mavenCleanGen.mavenClean24;
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
@@ -4347,18 +4356,30 @@ let
     mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
 
     mavenPluginGen = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin { };
+    mavenPlugin243 = self.mavenPlugins.mavenPluginGen.mavenPlugin243;
+    mavenPlugin251 = self.mavenPlugins.mavenPluginGen.mavenPlugin251;
     mavenPlugin26 = self.mavenPlugins.mavenPluginGen.mavenPlugin26;
+    mavenPlugin27 = self.mavenPlugins.mavenPluginGen.mavenPlugin27;
+    mavenPlugin28 = self.mavenPlugins.mavenPluginGen.mavenPlugin28;
+
+    mavenResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin { };
+    mavenResources23 = self.mavenPlugins.mavenResourcesGen.mavenResources23;
+    mavenResources26 = self.mavenPlugins.mavenResourcesGen.mavenResources26;
 
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
+    mavenRemoteResources10alpha6 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10alpha6;
+    mavenRemoteResources10beta2 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10beta2;
     mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
     mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
+    mavenRemoteResources13 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources13;
 
     mavenSiteGen = callPackage ../development/java-modules/maven-plugins/maven-site-plugin { };
     mavenSite30beta3 = self.mavenPlugins.mavenSiteGen.mavenSite30beta3;
 
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
+    modelloMavenPlugin141 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin141;
 
     wagonWebdavGen = callPackage ../development/java-modules/maven-plugins/wagon-webdav { };
     wagonWebdav10beta2 = self.mavenPlugins.wagonWebdavGen.wagonWebdav10beta2;
