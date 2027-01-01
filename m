From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.jupyterlab: 4.6.4 -> 4.7.0
Date: Fri, 01 Jan 2027 20:23:00 +0000
Message-ID: <610269.patch.0c531bd00b51@nixpkgs.nixlore.dev>
In-Reply-To: <610269@nixpkgs.nixlore.dev>
References: <610269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610269/commits/0c531bd00b51eea708d9a4569083b5d36026e74e
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-6
---
 .../python-modules/jupyterlab/default.nix     | 12 +++----
 .../jupyterlab/missing-hashes.json            | 34 +++++++++++++------
 2 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index b00fc771ac53..ff221bf88c83 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -14,7 +14,7 @@
 
   # dependencies
   async-lru,
-  httpx,
+  httpx2,
   ipykernel,
   jinja2,
   jupyter-core,
@@ -23,7 +23,6 @@
   jupyterlab-server,
   notebook-shim,
   packaging,
-  tomli,
   tornado,
   traitlets,
 
@@ -38,14 +37,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlab";
-  version = "4.6.4";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlab";
     repo = "jupyterlab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UEyqx8xibK2Ll1zqWJBoilAvvjypF6zuSR2ywXXseqE=";
+    hash = "sha256-uS8BeTn8qhp9dPKBnaT4iA1BPF56eKyIbAYzpEHIK6I=";
   };
 
   nativeBuildInputs = [
@@ -67,7 +66,7 @@ buildPythonPackage (finalAttrs: {
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
     sourceRoot = "${finalAttrs.src.name}/jupyterlab/staging";
-    hash = "sha256-aGQkcZmNYS1plaZReN9oLMVwbDO6/zyQX/NUSGFzg+4=";
+    hash = "sha256-MCCgKIesAG6H00yN7syb3ubvBIIz2b94aLnTQ5ksboA=";
   };
 
   preBuild = ''
@@ -76,7 +75,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     async-lru
-    httpx
+    httpx2
     ipykernel
     jinja2
     jupyter-builder
@@ -86,7 +85,6 @@ buildPythonPackage (finalAttrs: {
     jupyterlab-server
     notebook-shim
     packaging
-    tomli
     tornado
     traitlets
   ];
diff --git a/pkgs/development/python-modules/jupyterlab/missing-hashes.json b/pkgs/development/python-modules/jupyterlab/missing-hashes.json
index cf8aa55e2602..5053eed6c868 100644
--- a/pkgs/development/python-modules/jupyterlab/missing-hashes.json
+++ b/pkgs/development/python-modules/jupyterlab/missing-hashes.json
@@ -1,12 +1,26 @@
 {
-  "@rspack/binding-darwin-arm64@npm:2.0.2": "13d0f6a236d4ee05b1eae66e3860b234fe6df32af516a39faf14bce01f49dfcb5146cb72850f8b1e21865ec69d2ba1151a31510641e52d5fc9cf2f1bb735315d",
-  "@rspack/binding-darwin-x64@npm:2.0.2": "8330c57d6e210aed69a7a5f02cb42e8460bb943a0c378cf24b93822455a5512afa8832d629b29831f247a4e50883898e10398e205cf4107c6a507a73937aec9f",
-  "@rspack/binding-linux-arm64-gnu@npm:2.0.2": "4f9f307b0d4b327b49f11701fc30a4d124f37f96c92f386de2a69efc2175cbd03f2f88c86b3e080fac2073bf76692649867e9c270d93e6a9b75b0770ebeef0cb",
-  "@rspack/binding-linux-arm64-musl@npm:2.0.2": "83eaff42d9eca1304999a9fb4bdc37b3b43b3bb7d777ee1dd54af67aa1ea034cccb296f7c824ba348fc12e96afc3e46c3a219d6b95f1e6fc49dde9b74cc6505d",
-  "@rspack/binding-linux-x64-gnu@npm:2.0.2": "d207afa503dc34c7bf90c6ab887377dc0ba30ee93af542af4de3948ff78679fcfe7c7c1c7dcac2a75557cfabe9409521f59760189eb70375746f80cbfe9e047f",
-  "@rspack/binding-linux-x64-musl@npm:2.0.2": "2ecc1b5961cde788e2bc3a9d752a0327123388ca92f1bfeefc916e9b89502c9f334edcbec1bffa529dbd57893341aa3acb67483d530373a90da136e3600ee163",
-  "@rspack/binding-wasm32-wasi@npm:2.0.2": "e969c1fab73f1e2a7b0f635d8c155dcd5d79e97ee21e47fd1e8e498da5cb5131d2a7e3bc960016afbb500688961c3f573d93a0b44578be1a67f0680b51ea612a",
-  "@rspack/binding-win32-arm64-msvc@npm:2.0.2": "9ea9439581e2630e235eb2429054c8bbf676cb28a11b440cc67da0211731a44d9150d7839e47fdea6d718935ae00a3b1d5070b33d244f04bec4025524d34ef04",
-  "@rspack/binding-win32-ia32-msvc@npm:2.0.2": "80a54c2b82e10b019d6fefbfa0a2b1493f18d5a62be86ef123b68099873df80f6ae6eeac33b797dab27cc436e52b61eaab14f9ba524055c0cd3045b1c8316c1d",
-  "@rspack/binding-win32-x64-msvc@npm:2.0.2": "88fe62c5c0093bde541019a3b72f0e6bce9c1026cbb9121bd5c0017b7d3ab89fa8a950a17fcd3317c4968ffe5ddabcd2a603ea15ae9fd2e55842cd90a3d43c6e"
+  "@rspack/binding-darwin-arm64@npm:2.3.7": "a8cc68bbaaf7a543c4be3dcc2fa6c210dfc623ff75690b87e165f821790d4b7fc68b2426d9e1a2687d34afd49928c499e7cab0dca62bc6a4884f923316d241bd",
+  "@rspack/binding-darwin-x64@npm:2.3.7": "5f593568e4582e01ff100cdfcd6953d7cd7da98cce1468a4fb84d3f323ba3d78e636c36cf49408b624b997c72d008ce3e2cef858720c1245868aff560fb169e1",
+  "@rspack/binding-linux-arm64-gnu@npm:2.3.7": "c47acc557e55e3189c7f74408604e1c2e75d0ef41836a1ac790798b7e34bb07ca70b1b97f21342e34ffabbe73223a6ecccb3599f85377b8a105b4699ccc1e84f",
+  "@rspack/binding-linux-arm64-musl@npm:2.3.7": "8a0215d8875688eeab6a19558d308eece25a58fde195aee6e3bbc934c2851706b8a560b16271ddf9e20b338a478a606b016996875fff9b3e65cf0f33b74cfba0",
+  "@rspack/binding-linux-ppc64-gnu@npm:2.3.7": "507d66aeab488d228bb7f60b5a44abefd7405d23b74e6aa8e4f1ad0835ddc7f9a8d52dd5fe947edd9a924366c2f008961adc8797427d2836d8911071a7c09149",
+  "@rspack/binding-linux-riscv64-gnu@npm:2.3.7": "fc3c387e213462e5deb7f6e2c581d6b6549757b8fe6a888ed4343222d8f5b2f141af7e1d2265d1d764b9c231187c63f0070428236f321d078be822ef2152ea57",
+  "@rspack/binding-linux-riscv64-musl@npm:2.3.7": "c330b5dce00b0bcf63440fe2ec6fe7d9371babb5bca018acae1c8138d6b418fac2f88beaea08fba53eea87411023c87fec6e471c111db99db5b81b8ed3ce986e",
+  "@rspack/binding-linux-s390x-gnu@npm:2.3.7": "e79ab13fb2e1cd624051e4f530333cc2cb66c3b8d1adefe2502486e50381d0624d7a26490db0411c3e7c81a93caf5c9ed57d2bf19ce3090cc305b5126c2cb628",
+  "@rspack/binding-linux-x64-gnu@npm:2.3.7": "69eb8b94775e94a2cfe99ca11fd3fca2e296b9b8c658838969568a6fbf96ec161503fef457c1f0210d068fbf3b62e17abfa0b31d5f7bdb1e307ea9463e06cd08",
+  "@rspack/binding-linux-x64-musl@npm:2.3.7": "dcb0d14e66404735cdc76899ded80d18a8b202630e405a35a2090fe848560ad673b468c27a8e1991227bc878ec3363eefbb5363e6ef4453850e9301656409346",
+  "@rspack/binding-wasm32-wasi@npm:2.3.7": "ccd012ae2dba6c1aaa3f6b1cd3f3038134b3680da0a2453b78d83c0120f815720c7b70a6a83f81901c128bdbb7295cf602385e7075c33388d052ba8219222780",
+  "@rspack/binding-win32-arm64-msvc@npm:2.3.7": "a93b3820b9c7cf28847d866c0bf60f5072a2bf8a042d8a94e9b0982c25764205579358efa723c73dfa751ada43675489143d12f85e53da6a1b9636007ca72a30",
+  "@rspack/binding-win32-ia32-msvc@npm:2.3.7": "7aa3879f826744ae0daf0577e5af5eb37ef969fc33b2c330130cba43745d28f01b1b33d95567f5929690357417c570d5d5a8e5d3d12a500cb5c75eb343da96d4",
+  "@rspack/binding-win32-x64-msvc@npm:2.3.7": "0dc0a01ae068152a652dddea2b564971cf76f4324c7e10745b413772f28aa527b3ba983dcc15e33916c4edf398d099371d2a7cf1ac02b8b795d4205a7a6d74a2",
+  "@rspack/resolver-binding-darwin-arm64@npm:0.2.8": "b1bc10932336361ff43adee8125b202b684c41309b224e0ef6723ac04a476754c3f94c94a5f2b7f12692ef7d3d316c278a3dc8d9ab542d6b523437419370e629",
+  "@rspack/resolver-binding-darwin-x64@npm:0.2.8": "dc05a2d44ac926c8c78812c88dab3249f89ba2bbbf2e7e2a71058819049cf68a21acdbeaba2b10a5d76cfacbf0cff31631fb6fdbbcb0fcec5057ebe78352ae0f",
+  "@rspack/resolver-binding-linux-arm64-gnu@npm:0.2.8": "74d9ee006f820c1a66b2099b8746c5fc99362fb4864ac58bbb48b849c81f01fa7cc09802b0e2424df9d2a5a4a8a3150532c3df6e234e39505eb5a51c2e94cb44",
+  "@rspack/resolver-binding-linux-arm64-musl@npm:0.2.8": "2f1f1d6180b32bdc98dd2232824f5f2c2231b89d6b6b5e4239bf794388eefad34b658055223b3e2f0cb49ba56bfaf8457da6b2fd339d1315c515ce671621999b",
+  "@rspack/resolver-binding-linux-x64-gnu@npm:0.2.8": "100179715730cec18ae66e15cd4ab89598b1b578af37d6a5249ee33ce8e1982c9aa8d5aa70e211e0b4712236b50648530671b7d21442f7ca0f66b45d2eec5af8",
+  "@rspack/resolver-binding-linux-x64-musl@npm:0.2.8": "26da6f7a158d91e22af2f7f50b9d0616464165d52269ac6560365d43e8c4fb37ba8973adf7ba52b22265c10d0ce28c04710cb457183c8625b4b2eb74bc9589cd",
+  "@rspack/resolver-binding-wasm32-wasi@npm:0.2.8": "cbfb16d51044b713d5197eb7c876cab42b34b0ff3519eaaf16f3ee8f1243165f25b71edaf465bd08ca4f9d5c2ada99a850d79a41615f37b7ae07072763462e2b",
+  "@rspack/resolver-binding-win32-arm64-msvc@npm:0.2.8": "54e18b344e09ee0d84e33117b6973085800034dcc136a50d753be0a6bfb8060096bc478f351b4f5821fa4a52b5e30dca86e040981d10ac602e5661f0d935bde9",
+  "@rspack/resolver-binding-win32-ia32-msvc@npm:0.2.8": "c15db90db0c20e6ebe667489a4615a069f066a6230caf0840bbc8590b1976d2188476262f014e4978b8cfd71c6a1fd441e9b087ebebb2031e8bd89c333cf27ee",
+  "@rspack/resolver-binding-win32-x64-msvc@npm:0.2.8": "3173b83886aa02dae536decaae50b8e489fe44fb73da27b21d3c4c7dac56cde60c78a0e16baae121ead6d495b6808975bc51731ef579039af72010b52eba62f8"
 }
