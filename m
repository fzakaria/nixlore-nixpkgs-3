From: "Vasiliy Yorkin" <vasiliy.yorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.secp256k1: init at 0.4.0
Date: Wed, 31 Jul 2019 07:25:11 +0000
Message-ID: <65627.patch.cbf2525427ee@nixpkgs.nixlore.dev>
In-Reply-To: <65627@nixpkgs.nixlore.dev>
References: <65627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65627/commits/cbf2525427eea23fedb1e14d18a2c637dfa442c1
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/secp256k1/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/secp256k1/default.nix

diff --git a/pkgs/development/ocaml-modules/secp256k1/default.nix b/pkgs/development/ocaml-modules/secp256k1/default.nix
new file mode 100644
index 000000000000..69b276db90ec
--- /dev/null
+++ b/pkgs/development/ocaml-modules/secp256k1/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchFromGitHub, buildDunePackage, base, stdio, configurator, secp256k1 }:
+
+buildDunePackage rec {
+  pname = "secp256k1";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "dakk";
+    repo = "secp256k1-ml";
+    rev = "42c04c93e2ed9596f6378676e944c8cfabfa69d7";
+    sha256 = "1zw2kgg181a9lj1m8z0ybijs8gw9w1kk990avh1bp9x8kc1asffg";
+  };
+
+  buildInputs = [ base stdio configurator secp256k1 ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/dakk/secp256k1-ml;
+    description = "Elliptic curve library secp256k1 wrapper for Ocaml";
+    license = licenses.mit;
+    maintainers = [ maintainers.vyorkin ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3b807c932f0a..7fc9bb7b226b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -591,6 +591,10 @@ let
 
     result = callPackage ../development/ocaml-modules/ocaml-result { };
 
+    secp256k1 = callPackage ../development/ocaml-modules/secp256k1 {
+      inherit (pkgs) secp256k1;
+    };
+
     seq = callPackage ../development/ocaml-modules/seq { };
 
     sequence = callPackage ../development/ocaml-modules/sequence { };
