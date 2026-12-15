From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hindsight-cli: 1.3.1 -> 1.3.2
Date: Tue, 15 Dec 2026 14:03:55 +0000
Message-ID: <602785.patch.39396fcaae25@nixpkgs.nixlore.dev>
In-Reply-To: <602785@nixpkgs.nixlore.dev>
References: <602785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602785/commits/39396fcaae25d8828aa05ff45be931243ff4393e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hindsight-cli/Cargo.lock  | 163 +++++++++++-----------
 pkgs/by-name/hi/hindsight-cli/package.nix |   4 +-
 2 files changed, 85 insertions(+), 82 deletions(-)

diff --git a/pkgs/by-name/hi/hindsight-cli/Cargo.lock b/pkgs/by-name/hi/hindsight-cli/Cargo.lock
index 0e8094958771..381941186660 100644
--- a/pkgs/by-name/hi/hindsight-cli/Cargo.lock
+++ b/pkgs/by-name/hi/hindsight-cli/Cargo.lock
@@ -90,9 +90,9 @@ checksum = "1505bd5d3d116872e7271a6d4e16d81d0c8570876c8de68093a09ac269d8aac0"
 
 [[package]]
 name = "autocfg"
-version = "1.5.1"
+version = "1.5.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
+checksum = "107d767ae7f210ff0fc54d5c3a5b82d419af40bac5d038cc0a8a85c1c9720d0c"
 
 [[package]]
 name = "base64"
@@ -150,9 +150,9 @@ dependencies = [
 
 [[package]]
 name = "cc"
-version = "1.13.0"
+version = "1.14.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "53b4e5299ae8fd0d9e848f3efafd5b4feed729b8c731df9d62375cb1efdc3f4e"
+checksum = "e2c83b047f9bcb5587644e37662f4d130495e397921920a78a9f7508bb9f9fc9"
 dependencies = [
  "find-msvc-tools",
  "shlex",
@@ -166,9 +166,9 @@ checksum = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
 
 [[package]]
 name = "chrono"
-version = "0.4.45"
+version = "0.4.46"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "1aa79e62e7697b8e29b513a68abacf485adcd1fe8284a4316c5ae868e6633327"
+checksum = "5431821880927e54cba8ee9780c01a498b96e7ae3e8fc9916bdd85c073c1e8cb"
 dependencies = [
  "iana-time-zone",
  "js-sys",
@@ -261,16 +261,6 @@ dependencies = [
  "windows-sys 0.59.0",
 ]
 
-[[package]]
-name = "core-foundation"
-version = "0.9.4"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "91e195e091a93c46f7102ec7818a2aa394e1e1771c3ab4825963fa03e45afb8f"
-dependencies = [
- "core-foundation-sys",
- "libc",
-]
-
 [[package]]
 name = "core-foundation"
 version = "0.10.1"
@@ -469,9 +459,9 @@ checksum = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
 
 [[package]]
 name = "find-msvc-tools"
-version = "0.1.17"
+version = "0.1.18"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f35b0b9b788e7109a8eb0607f5c8a13495edee3ef8e246f60f0664a7cd25b277"
+checksum = "4bdf85a5bc8b49a7a104626cda0d7687a65acf630529b5486b88f92a0d1160c1"
 
 [[package]]
 name = "fnv"
@@ -599,9 +589,9 @@ dependencies = [
 
 [[package]]
 name = "getrandom"
-version = "0.4.3"
+version = "0.4.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
+checksum = "5f75376cdd048a779756122d303fbc591883b726d51683b0d6f681990d188f3f"
 dependencies = [
  "cfg-if",
  "libc",
@@ -663,7 +653,7 @@ checksum = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
 
 [[package]]
 name = "hindsight-cli"
-version = "1.3.1"
+version = "1.3.2"
 dependencies = [
  "anyhow",
  "base64 0.22.1",
@@ -748,9 +738,9 @@ checksum = "6dbf3de79e51f3d586ab4cb9d5c3e2c14aa28ed23d180cf89b4df0454a69cc87"
 
 [[package]]
 name = "hyper"
-version = "1.13.0"
+version = "1.13.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "229c6ff5584df4c6becbfe00567128bac768c8cd32ebc8a8366bd81ed072e8f3"
+checksum = "0b4103e2402359816f712c8d94e2258d6a1af36030e67bdec27448b22526eb0c"
 dependencies = [
  "atomic-waker",
  "bytes",
@@ -800,9 +790,9 @@ dependencies = [
 
 [[package]]
 name = "hyper-util"
-version = "0.1.21"
+version = "0.1.22"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "ddc03d96684f9226b8a787cdb71488417b53ab5ea8fdb1dac946cb9431cc8bff"
+checksum = "94af64f0498600fb68aac31ebe9a148489f3f12b989fc22072be2b82368e268a"
 dependencies = [
  "base64 0.23.1",
  "bytes",
@@ -817,6 +807,7 @@ dependencies = [
  "percent-encoding",
  "pin-project-lite",
  "socket2",
+ "sync_wrapper",
  "system-configuration",
  "tokio",
  "tower-service",
@@ -960,9 +951,9 @@ dependencies = [
 
 [[package]]
 name = "indexmap"
-version = "2.14.2"
+version = "2.15.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "cc4e190f5d26ca7051642629da2c52fc03bde85a03197c99408dcd291734c855"
+checksum = "79f7d9f3c5adb32b20c91a75e49ba642d67cf8a0c3df7432e685f2bfefa14b78"
 dependencies = [
  "equivalent",
  "hashbrown 0.17.2",
@@ -1108,9 +1099,9 @@ dependencies = [
 
 [[package]]
 name = "memchr"
-version = "2.8.3"
+version = "2.8.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
+checksum = "4566d79b1fa17cb1520b5ec00f8d8865b2121b8e2e27a6ebbac504f45d86eb36"
 
 [[package]]
 name = "mime"
@@ -1130,9 +1121,9 @@ dependencies = [
 
 [[package]]
 name = "mio"
-version = "1.2.5"
+version = "1.2.6"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "20521a903f02b0a573cd6840e9d0a5a0cc043d361fe924092cd70f8556cc9c4a"
+checksum = "2cdc282e00476816b4c0672d24e3cbf09caf9fef4916d8910fd9ffcefaebdc0b"
 dependencies = [
  "libc",
  "log",
@@ -1217,13 +1208,13 @@ dependencies = [
 
 [[package]]
 name = "openssl-macros"
-version = "0.1.1"
+version = "0.1.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a948666b637a0f465e8564c73e89d4dde00d72d4d473cc972f390fc3dcee7d9c"
+checksum = "69b95b14a57dba1226deefbd9a1199f14bd1e8fbe47f87166ce2af627c8f7842"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.119",
+ "syn 3.0.10",
 ]
 
 [[package]]
@@ -1408,9 +1399,9 @@ dependencies = [
 
 [[package]]
 name = "r-efi"
-version = "6.0.0"
+version = "7.2.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136cf4cf27b57a6a0d9bf"
+checksum = "985ede7b27e96936c369ba18787c9178af0ef38d130792fc88e936242a7071c4"
 
 [[package]]
 name = "ratatui"
@@ -1579,9 +1570,9 @@ dependencies = [
 
 [[package]]
 name = "rustls"
-version = "0.23.48"
+version = "0.23.49"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "86c8de8f13bac4bb046743409c751e2343621c0293a805c143ede57c5c95c3f8"
+checksum = "4f50569e424c72a5b49c9f321ca3ecde65f8eb362d4e4c97d651575eb6bec11f"
 dependencies = [
  "once_cell",
  "rustls-pki-types",
@@ -1633,12 +1624,9 @@ dependencies = [
 
 [[package]]
 name = "schannel"
-version = "0.1.30"
+version = "0.1.31"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9cb23c424d8ee841bb4d813677ca237e2a610067d594fec130f87d6093495ab5"
-dependencies = [
- "windows-sys 0.61.2",
-]
+checksum = "9d6a5ee0111f29595ffb95fc780133e0761a4482075b081b45b35a75aa526078"
 
 [[package]]
 name = "schemars"
@@ -1679,7 +1667,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "b7f4bc775c73d9a02cde8bf7b2ec4c9d12743edf609006c7facc23998404cd1d"
 dependencies = [
  "bitflags",
- "core-foundation 0.10.1",
+ "core-foundation",
  "core-foundation-sys",
  "libc",
  "security-framework-sys",
@@ -1707,9 +1695,9 @@ dependencies = [
 
 [[package]]
 name = "serde"
-version = "1.0.229"
+version = "1.0.230"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
+checksum = "8437a8b4601ee770ce0c773480d21c760ee62f8fd64acfa662c4ab70a984f7a9"
 dependencies = [
  "serde_core",
  "serde_derive",
@@ -1717,18 +1705,18 @@ dependencies = [
 
 [[package]]
 name = "serde_core"
-version = "1.0.229"
+version = "1.0.230"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
+checksum = "10d1b8f4d9b0d838d1d99669695e4f1624eee663c864b8082bf19e9ee97d9d28"
 dependencies = [
  "serde_derive",
 ]
 
 [[package]]
 name = "serde_derive"
-version = "1.0.229"
+version = "1.0.230"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
+checksum = "b0ae7ca74a3d1f19b1f0505dd53c9be96d8f4b54175516764124da7422cfb85e"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -1748,9 +1736,9 @@ dependencies = [
 
 [[package]]
 name = "serde_json"
-version = "1.0.154"
+version = "1.0.157"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "e7e9cc8b1b85264074fbcc02a88680c4096b1e47df8f739dceb03bf482f04bd6"
+checksum = "debc07d7854b58dfc9e9b75c1ed833dbc8fa7e5a1458fc0c7e33d217567eb9cc"
 dependencies = [
  "itoa",
  "memchr",
@@ -1836,9 +1824,9 @@ dependencies = [
 
 [[package]]
 name = "signal-hook-registry"
-version = "1.4.8"
+version = "1.4.9"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c4db69cba1110affc0e9f7bcd48bbf87b3f4fc7c61fc9155afd4c469eb3d6c1b"
+checksum = "e8688983a5d291cd2220e0f2823aa7b29a2c221ae7066b5815408ea3a3808a34"
 dependencies = [
  "errno",
  "libc",
@@ -1864,9 +1852,9 @@ checksum = "3244542535d5de959d90ec55d1b5ff0fd2bb7b1310223907d5f11932847f7b59"
 
 [[package]]
 name = "socket2"
-version = "0.6.5"
+version = "0.6.7"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c3d1e2c7f27f8d4cb10542a02c49005dbd6e93095799d6f3be745fae9f8fedd4"
+checksum = "6c82ecb6d3ec0fdcb95f7888314ae961077031c05fb6977ed0f27dab5433f17b"
 dependencies = [
  "libc",
  "windows-sys 0.61.2",
@@ -1942,9 +1930,9 @@ dependencies = [
 
 [[package]]
 name = "sync_wrapper"
-version = "1.0.2"
+version = "1.0.3"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "0bf256ce5efdfa370213c1dabab5935a12e49f2c58d15e9eac2870d3b4f27263"
+checksum = "38e2e59f9899319b8392d162b49e5c1aa92bea310f46378de43eba6e47f5aebb"
 dependencies = [
  "futures-core",
 ]
@@ -1962,12 +1950,12 @@ dependencies = [
 
 [[package]]
 name = "system-configuration"
-version = "0.7.0"
+version = "0.8.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a13f3d0daba03132c0aa9767f98351b3488edc2c100cda2d2ec2b04f3d8d3c8b"
+checksum = "501336eb7ba9e417300a6a0fa985721065467aa83a6dcf0422a8e43e4c0328fa"
 dependencies = [
  "bitflags",
- "core-foundation 0.9.4",
+ "core-foundation",
  "system-configuration-sys",
 ]
 
@@ -1988,7 +1976,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 dependencies = [
  "fastrand",
- "getrandom 0.4.3",
+ "getrandom 0.4.4",
  "once_cell",
  "rustix 1.1.6",
  "windows-sys 0.61.2",
@@ -2046,9 +2034,9 @@ dependencies = [
 
 [[package]]
 name = "tokio"
-version = "1.54.1"
+version = "1.54.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b52fd3255258d26fac7264ab5a76b53c13367136dc011d3d6ad4f8ed070396a3"
+checksum = "f7702d3d4e86c25d85d951165f46c3ca888d603a63ed730268bec62f60d67312"
 dependencies = [
  "bytes",
  "libc",
@@ -2153,9 +2141,9 @@ checksum = "8df9b6e13f2d32c91b9bd719c00d1958837bc7dec474d94952798cc8e69eeec3"
 
 [[package]]
 name = "tracing"
-version = "0.1.44"
+version = "0.1.45"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
+checksum = "9261c4c33832b1ab2d4467efefbcb48b616461db0bc85dbbb398ef8058d71e77"
 dependencies = [
  "pin-project-lite",
  "tracing-core",
@@ -2163,12 +2151,9 @@ dependencies = [
 
 [[package]]
 name = "tracing-core"
-version = "0.1.36"
+version = "0.1.37"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "db97caf9d906fbde555dd62fa95ddba9eecfd14cb388e4f491a66d74cd5fb79a"
-dependencies = [
- "once_cell",
-]
+checksum = "35ce68ad442924d0ecb5b35745e9f6c4acff2825ebb76cfccafacef9eed5315f"
 
 [[package]]
 name = "try-lock"
@@ -2243,9 +2228,9 @@ checksum = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
 
 [[package]]
 name = "unicode-segmentation"
-version = "1.13.3"
+version = "1.14.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c6f5d3c3b1bf09027a88a6bc961fc00497d651009560b5463668dc81b0fa87a8"
+checksum = "8d309bcbf7a8c8c9b320728bfe9b8c49c0f177e26fd5bff47528db4cb7df8ddc"
 
 [[package]]
 name = "unicode-truncate"
@@ -2486,8 +2471,8 @@ dependencies = [
  "windows-implement",
  "windows-interface",
  "windows-link 0.2.1",
- "windows-result",
- "windows-strings",
+ "windows-result 0.4.1",
+ "windows-strings 0.5.1",
 ]
 
 [[package]]
@@ -2526,13 +2511,13 @@ checksum = "f4e57b2aae53a240c62b65069a63eaf8d5fa747f5d0d8e670c5210a98847bce4"
 
 [[package]]
 name = "windows-registry"
-version = "0.6.1"
+version = "0.101.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "02752bf7fbdcce7f2a27a742f798510f3e5ad88dbe84871e5168e2120c3d5720"
+checksum = "12fbe4d85e19fcacc2735a3585205c4fb144b6a434db14d4c17919f2caca2ae7"
 dependencies = [
- "windows-link 0.2.1",
- "windows-result",
- "windows-strings",
+ "windows-link 0.101.0",
+ "windows-result 0.101.0",
+ "windows-strings 0.101.0",
 ]
 
 [[package]]
@@ -2544,6 +2529,15 @@ dependencies = [
  "windows-link 0.2.1",
 ]
 
+[[package]]
+name = "windows-result"
+version = "0.101.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a02baed928b12dbc90e3a37d1504af179d275e13427510f6bcded0607c9251a7"
+dependencies = [
+ "windows-link 0.101.0",
+]
+
 [[package]]
 name = "windows-strings"
 version = "0.5.1"
@@ -2553,6 +2547,15 @@ dependencies = [
  "windows-link 0.2.1",
 ]
 
+[[package]]
+name = "windows-strings"
+version = "0.101.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3301e29c2a308301e0e84fe4242684b1310864f3e15aba65b4ae41f1a44f7f95"
+dependencies = [
+ "windows-link 0.101.0",
+]
+
 [[package]]
 name = "windows-sys"
 version = "0.48.0"
diff --git a/pkgs/by-name/hi/hindsight-cli/package.nix b/pkgs/by-name/hi/hindsight-cli/package.nix
index 2ea279f22da1..70adcf94709a 100644
--- a/pkgs/by-name/hi/hindsight-cli/package.nix
+++ b/pkgs/by-name/hi/hindsight-cli/package.nix
@@ -11,14 +11,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hindsight-cli";
-  version = "1.3.1";
+  version = "1.3.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
     repo = "hindsight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8sRDvbhM2fR+OVvSm8r4EQoRcfEubZNUMAEXiXzWcaQ=";
+    hash = "sha256-fDQmP7f7MBYgIRxwC6+5JR1ZAh+RQzCdBmoi9S1o9es=";
   };
 
   cargoRoot = "hindsight-cli";
