From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm2nix: init at 6.0
Date: Wed, 27 Apr 2016 20:25:15 +0000
Message-ID: <15045.patch.1dea21133c78@nixpkgs.nixlore.dev>
In-Reply-To: <15045@nixpkgs.nixlore.dev>
References: <15045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15045/commits/1dea21133c7892c3bf93091d986bc82f6669db1a
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        |  1 +
 pkgs/development/tools/npm2nix/default.nix | 40 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 ++-
 3 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/npm2nix/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ae38b7acf6aa..69d067b20e1b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -143,6 +143,7 @@
   garrison = "Jim Garrison <jim@garrison.cc>";
   gavin = "Gavin Rogers <gavin@praxeology.co.uk>";
   gebner = "Gabriel Ebner <gebner@gebner.org>";
+  gilligan = "Tobias Pflug <tobias.pflug@gmail.com>";
   giogadi = "Luis G. Torres <lgtorres42@gmail.com>";
   gleber = "Gleb Peregud <gleber.p@gmail.com>";
   globin = "Robin Gloster <mail@glob.in>";
diff --git a/pkgs/development/tools/npm2nix/default.nix b/pkgs/development/tools/npm2nix/default.nix
new file mode 100644
index 000000000000..e94848899e04
--- /dev/null
+++ b/pkgs/development/tools/npm2nix/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, lib, fetchFromGitHub, nodejs }:
+
+stdenv.mkDerivation rec {
+  version = "6.0.0";
+  name = "npm2nix-${version}";
+
+  src = fetchFromGitHub {
+    owner = "svanderburg";
+    repo = "npm2nix";
+
+    rev = "758b286acfb077051a17aa9579adc558deeebbd4";
+    sha256 = "0gmvpxvp75fqw7w7x0c1ywc1zghd1hl6iimbv4xnjwlxgh704yg6";
+  };
+
+  meta = with lib; {
+    description = "Generate nix expressions to build npm packages";
+    homepage = http://github.com/svanderburg/npm2nix/tree/reengineering2;
+    platforms = with platforms; linux ++ darwin;
+    maintainers = [ maintainers.gilligan ];
+  };
+
+  buildInputs = [ nodejs ];
+
+  buildPhase = ''
+    mkdir ./npm-home
+    export HOME=$(readlink -f ./npm-home)
+    npm install
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp -R node_modules $out
+    cp bin/npm2nix.js $out/bin/npm2nix
+    cp -R lib $out/
+    cp -R nix $out/
+
+    chmod +x $out/bin/npm2nix
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2df504e2f1f7..f96e23409bf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2195,7 +2195,9 @@ in
   else
     nodePackages_4_x;
 
-  npm2nix = nodePackages.npm2nix;
+  npm2nix = callPackage ../development/tools/npm2nix {
+    inherit fetchFromGitHub;
+  };
 
   ldapvi = callPackage ../tools/misc/ldapvi { };
 
