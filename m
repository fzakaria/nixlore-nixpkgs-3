From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] Remove jetty_gwt
Date: Fri, 04 Nov 2016 02:11:43 +0000
Message-ID: <20142.patch.66bdac04e8e5@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/66bdac04e8e5f860c2d598a37645b4309c925b4e
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/jetty-gwt/default.nix            | 13 -------------
 pkgs/top-level/all-packages.nix                     |  2 --
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/development/libraries/java/jetty-gwt/default.nix

diff --git a/pkgs/development/libraries/java/jetty-gwt/default.nix b/pkgs/development/libraries/java/jetty-gwt/default.nix
deleted file mode 100644
index 03433048270f..000000000000
--- a/pkgs/development/libraries/java/jetty-gwt/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation {
-  name = "jetty-gwt-6.1.14";
-  src = fetchurl {
-    url = http://repository.codehaus.org/org/mortbay/jetty/jetty-gwt/6.1.14/jetty-gwt-6.1.14.jar;
-    sha256 = "17x8ss75rx9xjn93rq861mdn9d6gw87rbrf24blawa6ahhb56ppf";
-  };
-  buildCommand = ''
-    mkdir -p $out/share/java
-    cp $src $out/share/java/$name.jar
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e2e02e74c91..04aa5e01930e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7422,8 +7422,6 @@ in
 
   jemalloc = callPackage ../development/libraries/jemalloc { };
 
-  jetty_gwt = callPackage ../development/libraries/java/jetty-gwt { };
-
   jshon = callPackage ../development/tools/parsing/jshon { };
 
   json_glib = callPackage ../development/libraries/json-glib { };
