From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vendor-bin: init at 0.1.13
Date: Sat, 20 Jan 2018 15:18:27 +0000
Message-ID: <34082.patch.7de451035c6a@nixpkgs.nixlore.dev>
In-Reply-To: <34082@nixpkgs.nixlore.dev>
References: <34082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34082/commits/7de451035c6a3e9378647901a62073c6d54c93f0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/cargo-vendor.nix      | 34 ---------------
 pkgs/build-support/rust/default.nix           |  8 +---
 pkgs/build-support/rust/fetchcargo.nix        |  4 +-
 .../cargo-vendor-bin/default.nix              | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 47 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/build-support/rust/cargo-vendor.nix
 create mode 100644 pkgs/tools/package-management/cargo-vendor-bin/default.nix

diff --git a/pkgs/build-support/rust/cargo-vendor.nix b/pkgs/build-support/rust/cargo-vendor.nix
deleted file mode 100644
index 9c379eaa3337..000000000000
--- a/pkgs/build-support/rust/cargo-vendor.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ fetchurl, stdenv }:
-let
-  inherit (stdenv) system;
-
-  version = "0.1.12";
-
-  hashes = {
-    x86_64-linux = "1hxlavcxy374yypfamlkygjg662lhll8j434qcvdawkvlidg5ii5";
-    x86_64-darwin = "1jkvhh710gwjnnjx59kaplx2ncfvkx9agfa76rr94sbjqq4igddm";
-  };
-  hash = hashes. ${system} or badSystem;
-
-  badSystem = throw "missing bootstrap hash for platform ${system}";
-
-  platforms = {
-    x86_64-linux = "x86_64-unknown-linux-musl";
-    x86_64-darwin = "x86_64-apple-darwin";
-  };
-  platform = platforms . ${system} or badSystem;
-
-in stdenv.mkDerivation {
-  name = "cargo-vendor-${version}";
-
-  src = fetchurl {
-     url = "https://github.com/alexcrichton/cargo-vendor/releases/download/${version}/cargo-vendor-${version}-${platform}.tar.gz";
-     sha256 = hash;
-  };
-
-  phases = "unpackPhase installPhase";
-
-  installPhase = ''
-    install -Dm755 cargo-vendor $out/bin/cargo-vendor
-  '';
-}
diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index d720532e1479..d463dedfffde 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -1,11 +1,7 @@
-{ fetchurl, stdenv, path, cacert, git, rust }:
+{ fetchurl, stdenv, path, cacert, git, rust, cargo-vendor-bin }:
 let
-  cargoVendor = import ./cargo-vendor.nix {
-    inherit fetchurl stdenv;
-  };
-
   fetchcargo = import ./fetchcargo.nix {
-    inherit stdenv cacert git rust cargoVendor;
+    inherit stdenv cacert git rust cargo-vendor-bin;
   };
 in
 { name, cargoSha256
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 19cffcd9c14e..1473b44b46ae 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -1,8 +1,8 @@
-{ stdenv, cacert, git, rust, cargoVendor }:
+{ stdenv, cacert, git, rust, cargo-vendor-bin }:
 { name ? "cargo-deps", src, srcs, sourceRoot, sha256, cargoUpdateHook ? "" }:
 stdenv.mkDerivation {
   name = "${name}-vendor";
-  nativeBuildInputs = [ cacert cargoVendor git rust.cargo ];
+  nativeBuildInputs = [ cacert cargo-vendor-bin git rust.cargo ];
   inherit src srcs sourceRoot;
 
   phases = "unpackPhase installPhase";
diff --git a/pkgs/tools/package-management/cargo-vendor-bin/default.nix b/pkgs/tools/package-management/cargo-vendor-bin/default.nix
new file mode 100644
index 000000000000..56483f03dac4
--- /dev/null
+++ b/pkgs/tools/package-management/cargo-vendor-bin/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, fetchurl }:
+let
+  inherit (stdenv) system;
+
+  version = "0.1.13";
+
+  hashes = {
+    x86_64-linux = "1znv8hm4z4bfb6kncf95jv6h20qkmz3yhhr8f4vz2wamynklm9pr";
+    x86_64-darwin = "0hcib4yli216qknjv7r2w8afakhl9yj19yyppp12c1p4pxhr1qr6";
+  };
+  hash = hashes. ${system} or badSystem;
+
+  badSystem = throw "missing bootstrap hash for platform ${system}";
+
+  platforms = {
+    x86_64-linux = "x86_64-unknown-linux-musl";
+    x86_64-darwin = "x86_64-apple-darwin";
+  };
+  platform = platforms . ${system} or badSystem;
+
+in stdenv.mkDerivation {
+  name = "cargo-vendor-bin-${version}";
+
+  src = fetchurl {
+     url = "https://github.com/alexcrichton/cargo-vendor/releases/download/${version}/cargo-vendor-${version}-${platform}.tar.gz";
+     sha256 = hash;
+  };
+
+  phases = "unpackPhase installPhase";
+
+  installPhase = ''
+    install -Dm755 cargo-vendor $out/bin/cargo-vendor
+  '';
+
+  meta = with lib; {
+    description = "Cargo subcommand to vendor crates.io dependencies";
+    homepage = "https://github.com/alexcrichton/cargo-vendor";
+    licenses = licenses.asl20;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = builtins.attrNames hashes;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bb89e9b67c7..37b1003fb143 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6490,6 +6490,7 @@ with pkgs;
     });
 
   cargo-edit = callPackage ../tools/package-management/cargo-edit { };
+  cargo-vendor-bin = callPackage ../tools/package-management/cargo-vendor-bin { };
 
   rainicorn = callPackage ../development/tools/rust/rainicorn { };
   rustfmt = callPackage ../development/tools/rust/rustfmt { };
