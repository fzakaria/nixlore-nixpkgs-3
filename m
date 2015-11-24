From: "Ollie Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroku: Update to 4.27.6. Fixes #10298
Date: Tue, 24 Nov 2015 16:41:05 +0000
Message-ID: <11249.patch.a86e5c5d2f07@nixpkgs.nixlore.dev>
In-Reply-To: <11249@nixpkgs.nixlore.dev>
References: <11249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11249/commits/a86e5c5d2f07a3d67bcd615a216ff7a9af8f5764
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 26 -------------
 pkgs/top-level/all-packages.nix           |  2 +-
 pkgs/top-level/go-packages.nix            | 47 +++++++++++++++++++++++
 3 files changed, 48 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/tools/heroku/default.nix

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
deleted file mode 100644
index f41ad639e45b..000000000000
--- a/pkgs/development/tools/heroku/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchurl, postgresql, ruby }:
-
-with stdenv.lib;
-stdenv.mkDerivation rec {
-  version = "3.42.20";
-  name = "heroku-${version}";
-
-  meta = {
-    homepage = "https://toolbelt.heroku.com";
-    description = "Everything you need to get started using Heroku";
-    maintainers = with maintainers; [ aflatter mirdhyn ];
-    license = licenses.mit;
-  };
-
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/assets.heroku.com/heroku-client/heroku-client-${version}.tgz";
-    sha256 = "1d472vm37lx5nyyaymjglavisb1mkyzbjglzjp5im7wjfifvsd29";
-  };
-
-  installPhase = ''
-    mkdir -p $out
-    cp -R * $out/
-  '';
-
-  buildInputs = [ ruby postgresql ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6802fa64da7..be17b6cf5a36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5672,7 +5672,7 @@ let
     inherit (perlPackages) LocaleGettext;
   };
 
-  heroku = callPackage ../development/tools/heroku { };
+  heroku = goPackages.heroku.bin;
 
   hyenae = callPackage ../tools/networking/hyenae { };
 
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 1da66c4de11b..6ead5401bb08 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -1608,6 +1608,21 @@ let
     };
   };
 
+  heroku = buildFromGitHub rec {
+    rev = "24f0282be5df12d343a4bbc4d868255227e46159";
+    owner = "heroku";
+    repo = "heroku-cli";
+    sha256 = "07bb6kw0c16kaz4x9lg26al9wkhhnj6ff7a7n3hnml35b0dnwnqr";
+    subPackages = [ "." ];
+    buildInputs = [ golock goreq netrc speakeasy crypto rollbar pkgs.makeWrapper ];
+    postInstall = ''
+      if [ -e $bin/bin/heroku-cli ]
+      then
+        wrapProgram $bin/bin/heroku-cli --set HEROKU_NODE_PATH ${pkgs.nodejs}/bin/node
+      fi
+    '';
+  };
+
   hologram = buildGoPackage rec {
     rev  = "63014b81675e1228818bf36ef6ef0028bacad24b";
     name = "hologram-${stdenv.lib.strings.substring 0 7 rev}";
@@ -3183,4 +3198,36 @@ let
     '';
   };
 
+  rollbar = buildFromGitHub {
+    rev    = "d8cae2dd0eb0ce093eca83bfd2122f31e12694a0";
+    owner  = "stvp";
+    repo   = "rollbar";
+    sha256 = "0pdag6qylggy0hdlkcdkx58sgk7hnfwy470fqq6lw0q8g2d9i3w7";
+  };
+
+  speakeasy = buildFromGitHub {
+    rev    = "c3278227c0f70a2151ebbaef1a0dbbaa36be3be3";
+    owner  = "dickeyxxx";
+    repo   = "speakeasy";
+    sha256 = "1l90kwghn9si89spmjibx54cjdzapagr4zxz5n4ppmjjn7fq7ifi";
+    excludedPackages = ["example"];
+    goPackageAliases = [
+      "github.com/bgentry/speakeasy"
+    ];
+  };
+
+  netrc = buildFromGitHub {
+    rev = "3acf1b3de25d89c7688c63bb45f6b07f566555ec";
+    owner = "dickeyxxx";
+    repo = "netrc";
+    sha256 = "0xa9kb83lf9d33bfmz7ksw4i722l9pwc9cm4w5ipha2b4fpyz7wp";
+  };
+
+  golock = buildFromGitHub {
+    rev = "81cedee99bbcf74827e24f71084f3d36bca29cac";
+    owner = "dickeyxxx";
+    repo = "golock";
+    sha256 = "0bl03pm7l1ylqm1z6wjl4z9i49fajf0wgwpqmvskqbziznmhagzi";
+  };
+
 }; in self
