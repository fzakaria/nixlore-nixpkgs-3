From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenwallet: 5.0.2 -> 5.3.2 and fix build
Date: Fri, 11 Dec 2026 07:43:40 +0000
Message-ID: <600656.patch.6d553473ff8f@nixpkgs.nixlore.dev>
In-Reply-To: <600656@nixpkgs.nixlore.dev>
References: <600656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600656/commits/6d553473ff8f4d2e922f935b7c8cb4536101768c
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgit2-sys 0.17 (pulled in by vergen-git2) requires libgit2 1.8.x,
which is older than pkgs.libgit2, so override cargoSetupHook's
LIBGIT2_NO_VENDOR=1 and use the vendored copy.

Also add sqlite to buildInputs: libsqlite3-sys (via sqlx) emits a bare
-lsqlite3 when pkg-config cannot find SQLite, which fails at link time.
---
 pkgs/by-name/ei/eigenwallet/package.nix       | 14 ++++-
 .../ei/eigenwallet/use-system-ca-store.patch  | 56 +++++++++----------
 2 files changed, 39 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index 34f679cf4a91..cde51dc00fd0 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -18,6 +18,7 @@
   libsodium,
   libsoup_3,
   openssl,
+  sqlite,
   unbound,
   webkitgtk_4_1,
   zeromq,
@@ -25,14 +26,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eigenwallet";
-  version = "5.0.2";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "eigenwallet";
     repo = "core";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-D1FRp44VKx1PngKFmoVKvoyyQ21cc8oqZxrLtHR5Ikw=";
+    hash = "sha256-DYbkC8Uy2CEBAKDvSqbT6MMketZXOgkhmrxE/5J6dKQ=";
 
     # Remove after upstream updates to Yarn 4.15
     # (packageManager in src-gui/package.json)
@@ -75,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mv tauri.conf.json.new src-tauri/tauri.conf.json
   '';
 
-  cargoHash = "sha256-C2N8lcpIcLq/phLbajWJJp7Oefu/mCcP/p/M/TF+foY=";
+  cargoHash = "sha256-YcCNDwt7fsT2X+pGSWXt1JmJnQKDOgX9iHN3PdYVkNc=";
 
   missingHashes = ./missing-hashes.json;
   yarnOfflineCache = yarn-berry_4.fetchYarnBerryDeps {
@@ -105,6 +106,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libsodium
     libsoup_3
     openssl
+    # libsqlite3-sys (via sqlx) links against the system SQLite
+    sqlite
     unbound
     webkitgtk_4_1
     zeromq
@@ -120,6 +123,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   preBuild = ''
+    # libgit2-sys 0.17 (via vergen-git2) requires libgit2 1.8.x, older than
+    # pkgs.libgit2, so override cargoSetupHook's LIBGIT2_NO_VENDOR=1 and use
+    # the vendored copy.
+    export LIBGIT2_NO_VENDOR=0
+
     pushd src-gui
     typeshare --lang=typescript --output-file ./src/models/tauriModel.ts \
       ../swap/src ../monero-rpc-pool/src ../electrum-pool/src ../monero-sys/src \
diff --git a/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch b/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch
index e996a119d629..cac5b74205d0 100644
--- a/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch
+++ b/pkgs/by-name/ei/eigenwallet/use-system-ca-store.patch
@@ -1,5 +1,5 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index c9ae0ca..1e88e2d 100644
+index aba9b91..9481ad3 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
 @@ -843,7 +843,6 @@ dependencies = [
@@ -44,7 +44,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "electrum-client"
  version = "0.24.1"
-@@ -3046,10 +3027,9 @@ dependencies = [
+@@ -3045,10 +3026,9 @@ dependencies = [
   "byteorder",
   "libc",
   "log",
@@ -78,16 +78,16 @@ index c9ae0ca..1e88e2d 100644
  ]
  
  [[package]]
-@@ -6535,7 +6515,7 @@ dependencies = [
-  "sqlx",
+@@ -6536,7 +6516,7 @@ dependencies = [
   "swap-serde",
+  "tempfile",
   "tokio",
 - "tokio-rustls 0.26.4",
 + "tokio-rustls",
   "tor-rtcompat",
   "tower-http",
   "tracing",
-@@ -6788,10 +6768,10 @@ dependencies = [
+@@ -6792,10 +6772,10 @@ dependencies = [
   "libc",
   "log",
   "openssl",
@@ -100,7 +100,7 @@ index c9ae0ca..1e88e2d 100644
   "security-framework-sys",
   "tempfile",
  ]
-@@ -7305,12 +7285,6 @@ dependencies = [
+@@ -7309,12 +7289,6 @@ dependencies = [
   "syn 2.0.117",
  ]
  
@@ -113,7 +113,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "openssl-probe"
  version = "0.2.1"
-@@ -8812,14 +8786,14 @@ dependencies = [
+@@ -8816,14 +8790,14 @@ dependencies = [
   "pin-project-lite",
   "quinn",
   "rustls 0.23.37",
@@ -130,7 +130,7 @@ index c9ae0ca..1e88e2d 100644
   "tokio-util",
   "tower",
   "tower-http",
-@@ -8858,7 +8832,7 @@ dependencies = [
+@@ -8862,7 +8836,7 @@ dependencies = [
   "serde_json",
   "sync_wrapper 1.0.2",
   "tokio",
@@ -139,7 +139,7 @@ index c9ae0ca..1e88e2d 100644
   "tokio-util",
   "tower",
   "tower-http",
-@@ -9100,31 +9074,6 @@ dependencies = [
+@@ -9104,31 +9078,6 @@ dependencies = [
   "windows-sys 0.61.2",
  ]
  
@@ -171,7 +171,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "rustls"
  version = "0.21.12"
-@@ -9134,7 +9083,7 @@ dependencies = [
+@@ -9138,7 +9087,7 @@ dependencies = [
   "log",
   "ring 0.17.14",
   "rustls-webpki 0.101.7",
@@ -180,7 +180,7 @@ index c9ae0ca..1e88e2d 100644
  ]
  
  [[package]]
-@@ -9153,28 +9102,16 @@ dependencies = [
+@@ -9157,28 +9106,16 @@ dependencies = [
   "zeroize",
  ]
  
@@ -211,7 +211,7 @@ index c9ae0ca..1e88e2d 100644
  ]
  
  [[package]]
-@@ -9208,10 +9145,10 @@ dependencies = [
+@@ -9212,10 +9149,10 @@ dependencies = [
   "log",
   "once_cell",
   "rustls 0.23.37",
@@ -224,7 +224,7 @@ index c9ae0ca..1e88e2d 100644
   "security-framework-sys",
   "webpki-root-certs 0.26.11",
   "windows-sys 0.59.0",
-@@ -9229,10 +9166,10 @@ dependencies = [
+@@ -9233,10 +9170,10 @@ dependencies = [
   "log",
   "once_cell",
   "rustls 0.23.37",
@@ -237,7 +237,7 @@ index c9ae0ca..1e88e2d 100644
   "security-framework-sys",
   "webpki-root-certs 1.0.6",
   "windows-sys 0.61.2",
-@@ -9433,16 +9370,6 @@ version = "1.0.9"
+@@ -9437,16 +9374,6 @@ version = "1.0.9"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d68f2ec51b097e4c1a75b681a8bec621909b5e91f15bb7b840c4f2f7b01148b2"
  
@@ -254,7 +254,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "sct"
  version = "0.7.1"
-@@ -9579,19 +9506,6 @@ dependencies = [
+@@ -9583,19 +9510,6 @@ dependencies = [
   "quote",
  ]
  
@@ -274,7 +274,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "security-framework"
  version = "3.7.0"
-@@ -10318,8 +10232,6 @@ dependencies = [
+@@ -10322,8 +10236,6 @@ dependencies = [
   "once_cell",
   "paste",
   "percent-encoding",
@@ -283,7 +283,7 @@ index c9ae0ca..1e88e2d 100644
   "serde",
   "serde_json",
   "sha2",
-@@ -10330,7 +10242,6 @@ dependencies = [
+@@ -10334,7 +10246,6 @@ dependencies = [
   "tokio-stream",
   "tracing",
   "url",
@@ -291,7 +291,7 @@ index c9ae0ca..1e88e2d 100644
  ]
  
  [[package]]
-@@ -11926,17 +11837,6 @@ dependencies = [
+@@ -11934,17 +11845,6 @@ dependencies = [
   "tokio",
  ]
  
@@ -309,7 +309,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "tokio-rustls"
  version = "0.26.4"
-@@ -11978,13 +11878,11 @@ checksum = "511de3f85caf1c98983545490c3d09685fa8eb634e57eec22bb4db271f46cbd8"
+@@ -11986,13 +11886,11 @@ checksum = "511de3f85caf1c98983545490c3d09685fa8eb634e57eec22bb4db271f46cbd8"
  dependencies = [
   "futures-util",
   "log",
@@ -325,7 +325,7 @@ index c9ae0ca..1e88e2d 100644
  ]
  
  [[package]]
-@@ -13421,14 +13319,12 @@ dependencies = [
+@@ -13429,14 +13327,12 @@ dependencies = [
   "http 0.2.12",
   "httparse",
   "log",
@@ -341,7 +341,7 @@ index c9ae0ca..1e88e2d 100644
  ]
  
  [[package]]
-@@ -14261,26 +14157,6 @@ dependencies = [
+@@ -14269,26 +14165,6 @@ dependencies = [
   "system-deps",
  ]
  
@@ -368,7 +368,7 @@ index c9ae0ca..1e88e2d 100644
  [[package]]
  name = "webpki-root-certs"
  version = "0.26.11"
-@@ -14299,24 +14175,6 @@ dependencies = [
+@@ -14307,24 +14183,6 @@ dependencies = [
   "rustls-pki-types",
  ]
  
@@ -394,7 +394,7 @@ index c9ae0ca..1e88e2d 100644
  name = "webpki-roots"
  version = "0.25.4"
 diff --git a/Cargo.toml b/Cargo.toml
-index 720807c..7f690ca 100644
+index ac5941e..f377b65 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
 @@ -33,7 +33,7 @@ members = [
@@ -420,7 +420,7 @@ index 8bf5f0f..c3e1ab5 100644
  bitcoin = { workspace = true }
  derive_builder = "0.20.2"
 diff --git a/electrum-pool/Cargo.toml b/electrum-pool/Cargo.toml
-index 61fb96d..1585e29 100644
+index 053fe57..b780c87 100644
 --- a/electrum-pool/Cargo.toml
 +++ b/electrum-pool/Cargo.toml
 @@ -5,7 +5,7 @@ authors = ["eigenwallet Team <help@unstoppableswap.net>"]
@@ -433,7 +433,7 @@ index 61fb96d..1585e29 100644
  futures = { workspace = true }
  once_cell = { workspace = true }
 diff --git a/monero-rpc-pool/Cargo.toml b/monero-rpc-pool/Cargo.toml
-index 4179a0c..f78a0f4 100644
+index acf0d56..f430c6c 100644
 --- a/monero-rpc-pool/Cargo.toml
 +++ b/monero-rpc-pool/Cargo.toml
 @@ -43,7 +43,7 @@ serde_json = { workspace = true }
@@ -459,7 +459,7 @@ index dbfbcf6..b51c8c8 100644
  tokio = { workspace = true, features = ["sync", "time", "rt"] }
  tracing = { workspace = true }
 diff --git a/swap-feed/Cargo.toml b/swap-feed/Cargo.toml
-index cee153f..14db721 100644
+index e477452..dc70005 100644
 --- a/swap-feed/Cargo.toml
 +++ b/swap-feed/Cargo.toml
 @@ -20,7 +20,7 @@ serde = { workspace = true }
@@ -472,10 +472,10 @@ index cee153f..14db721 100644
  tracing-subscriber = { workspace = true }
  url = { workspace = true }
 diff --git a/swap/Cargo.toml b/swap/Cargo.toml
-index d7c8182..7cc0343 100644
+index bad320a..ddbede3 100644
 --- a/swap/Cargo.toml
 +++ b/swap/Cargo.toml
-@@ -118,7 +118,7 @@ strum = { workspace = true, features = ["derive"] }
+@@ -119,7 +119,7 @@ strum = { workspace = true, features = ["derive"] }
  typeshare = { workspace = true }
  
  # Database
