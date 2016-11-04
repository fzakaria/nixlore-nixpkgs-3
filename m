From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] Remove jetty_util
Date: Fri, 04 Nov 2016 02:11:42 +0000
Message-ID: <20142.patch.ac44a1b6aace@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/ac44a1b6aaceee6f2070cd5e3baf14053caf0d0f
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/jetty-util/default.nix           | 13 -------------
 pkgs/top-level/all-packages.nix                     |  2 --
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/development/libraries/java/jetty-util/default.nix

diff --git a/pkgs/development/libraries/java/jetty-util/default.nix b/pkgs/development/libraries/java/jetty-util/default.nix
deleted file mode 100644
index 349339aad440..000000000000
--- a/pkgs/development/libraries/java/jetty-util/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation {
-  name = "jetty-util-6.1.16";
-  src = fetchurl {
-    url = http://repository.codehaus.org/org/mortbay/jetty/jetty-util/6.1.16/jetty-util-6.1.16.jar;
-    sha256 = "1ld94lb5dk7y6sjg1rq8zdk97wiy56ik5vbgy7yjj4f6rz5pxbyq";
-  };
-  buildCommand = ''
-    mkdir -p $out/share/java
-    cp $src $out/share/java/$name.jar
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60066d719641..5e2e02e74c91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7424,8 +7424,6 @@ in
 
   jetty_gwt = callPackage ../development/libraries/java/jetty-gwt { };
 
-  jetty_util = callPackage ../development/libraries/java/jetty-util { };
-
   jshon = callPackage ../development/tools/parsing/jshon { };
 
   json_glib = callPackage ../development/libraries/json-glib { };
