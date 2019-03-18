From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] rust-cbindgen_0_8_0: init at 0.8.0
Date: Mon, 18 Mar 2019 17:06:17 +0000
Message-ID: <57861.patch.122a66de9ee1@nixpkgs.nixlore.dev>
In-Reply-To: <57861@nixpkgs.nixlore.dev>
References: <57861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57861/commits/122a66de9ee1bdb599cef50061eeb76c2ad38b67
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a requirement for Firefox66. To retain compatibility with users
of rust-cbindgen I leave the others around since it usually breaks some
kind of compatibility.
---
 .../development/tools/rust/cbindgen/0_8_0.nix | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cbindgen/0_8_0.nix

diff --git a/pkgs/development/tools/rust/cbindgen/0_8_0.nix b/pkgs/development/tools/rust/cbindgen/0_8_0.nix
new file mode 100644
index 000000000000..dd8503cc11d4
--- /dev/null
+++ b/pkgs/development/tools/rust/cbindgen/0_8_0.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  name = "rust-cbindgen-${version}";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "eqrion";
+    repo = "cbindgen";
+    rev = "v${version}";
+    sha256 = "07cizbhr02x3rh07xhs10hzzs3lmmpf61g08sa62b98cgadvs9fq";
+  };
+
+  cargoSha256 = "00j5nm491zil6kpjns31qyd6z7iqd77b5qp4h7149s70qjwfq2cb";
+
+  meta = with stdenv.lib; {
+    description = "A project for generating C bindings from Rust code";
+    homepage = https://github.com/eqrion/cbindgen;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ jtojnar andir ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc673de4019f..0dc59ed8e020 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7283,6 +7283,9 @@ with pkgs;
   rust-bindgen = callPackage ../development/tools/rust/bindgen { };
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen { };
   rust-cbindgen_0_6_7 = callPackage ../development/tools/rust/cbindgen/0_6_7.nix { };
+  rust-cbindgen_0_8_0 = callPackage ../development/tools/rust/cbindgen/0_8_0.nix {
+    rustPlatform = rustPlatform_1_31;
+  };
   rustup = callPackage ../development/tools/rust/rustup {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
