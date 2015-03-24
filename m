From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add heroku-client
Date: Tue, 24 Mar 2015 10:04:43 +0000
Message-ID: <6964.patch.d2b906c77191@nixpkgs.nixlore.dev>
In-Reply-To: <6964@nixpkgs.nixlore.dev>
References: <6964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6964/commits/d2b906c771917148df29969b2b1cc9bb33207650
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/tools/heroku/default.nix

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
new file mode 100644
index 000000000000..d9767ee166c0
--- /dev/null
+++ b/pkgs/development/tools/heroku/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl, postgresql, ruby }:
+
+stdenv.mkDerivation rec {
+  version = "3.30.3";
+  name = "heroku-${version}";
+
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/assets.heroku.com/heroku-client/heroku-client-${version}.tgz";
+    sha256 = "0m9l04syli4ripkh37lwk0hq4silnp830ddsk3ph77iymzh2iz1f";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R * $out/
+  '';
+
+  buildInputs = [ ruby postgresql ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 888b8bea7819..cda6163037fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5287,6 +5287,8 @@ let
     inherit (perlPackages) LocaleGettext;
   };
 
+  heroku = callPackage ../development/tools/heroku { };
+
   hyenae = callPackage ../tools/networking/hyenae { };
 
   icmake = callPackage ../development/tools/build-managers/icmake { };
