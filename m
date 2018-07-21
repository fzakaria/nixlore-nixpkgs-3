From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add fetchclojar
Date: Sat, 21 Jul 2018 22:12:57 +0000
Message-ID: <43930.patch.c5ca3423366d@nixpkgs.nixlore.dev>
In-Reply-To: <43930@nixpkgs.nixlore.dev>
References: <43930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43930/commits/c5ca3423366db176392fd1c586fe263a590327cf
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchclojar/default.nix | 24 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/build-support/fetchclojar/default.nix

diff --git a/pkgs/build-support/fetchclojar/default.nix b/pkgs/build-support/fetchclojar/default.nix
new file mode 100644
index 000000000000..b1b821bf4d84
--- /dev/null
+++ b/pkgs/build-support/fetchclojar/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+{ version, artifactId, groupId, sha512, type ? "jar", suffix ? "" }:
+
+let
+  name = "${artifactId}-${version}";
+  m2Path = "${builtins.replaceStrings ["."] ["/"] groupId}/${artifactId}/${version}";
+  m2File = "${name}${suffix}.${type}";
+  src = fetchurl rec {
+      inherit sha512;
+      urls = [
+        "https://repo.clojars.org/${m2Path}/${m2File}"
+        "https://repo1.maven.org/maven2/${m2Path}/${m2File}"
+      ];
+  };
+in stdenv.mkDerivation rec {
+  inherit name m2Path m2File src;
+
+  installPhase = ''
+    mkdir -p $out/.m2/$m2Path
+    cp $src $out/.m2/$m2Path/$m2File
+  '';
+
+  phases = "installPhase";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a582ffa2eec4..d46264ec5e58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -158,6 +158,8 @@ with pkgs;
 
   fetchbzr = callPackage ../build-support/fetchbzr { };
 
+  fetchclojar = callPackage ../build-support/fetchclojar { };
+
   fetchcvs = callPackage ../build-support/fetchcvs { };
 
   fetchdarcs = callPackage ../build-support/fetchdarcs { };
