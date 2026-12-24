From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] grafana: 13.3.3 -> 13.3.4
Date: Thu, 24 Dec 2026 09:42:25 +0000
Message-ID: <606832.patch.d562c12a6a4c@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/d562c12a6a4c8092de06f6d4baf8deeafdbdb7ee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.3.4

Fix CVE-2026-110329, CVE-2026-111023, CVE-2026-119063,
    CVE-2026-130388, CVE-2026-130389, CVE-2026-130404, CVE-2026-142621
---
 pkgs/by-name/gr/grafana/missing-hashes.json | 34 +++++++++++----------
 pkgs/by-name/gr/grafana/package.nix         |  8 ++---
 2 files changed, 22 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/missing-hashes.json b/pkgs/by-name/gr/grafana/missing-hashes.json
index 73828defc8a1..b156ec02c3d5 100644
--- a/pkgs/by-name/gr/grafana/missing-hashes.json
+++ b/pkgs/by-name/gr/grafana/missing-hashes.json
@@ -158,21 +158,22 @@
   "@parcel/watcher-win32-arm64@npm:2.4.1": "a1395a97d1373dd7075da7234af8996302e45cb9d2507633a0f8188c239e8121e63842dded6fc13613986e0833c88435a8750b3c6b35d86b9e1af2b97430b940",
   "@parcel/watcher-win32-ia32@npm:2.4.1": "05a294e24923a02febe852154d8f8dd75fdeb53db8522c3bc87860523f1dc70d41a7507318b3ac93a24feda44526720dba2f1a7e0e20de7ca815c7dd175e3c11",
   "@parcel/watcher-win32-x64@npm:2.4.1": "28dc8dc547c4ef8b24193356bab99c4e5aafb2c8097e2d06b875c2ce4d767a9034ff82fbfac34a86fd331f8daea91a3aeee5c179ed69120c02e035f72dd44877",
-  "@rolldown/binding-android-arm-eabi@npm:1.2.14": "df974c55e0e4af6607dcf79bdfbd88478872ea3e8b4b1ff2bdfd9178f4dbfc33e2a901ca312545a0283df86126796c500b58971a7a4fff0a972ddced6656ef3e",
-  "@rolldown/binding-android-arm64@npm:1.2.14": "e3d68ee12f6c10d798b1a3d8f4a7da89efab94606e2b56cb230e6ddfe01b67215864f7e477fc4361bc8d0d30872414500345971644586f0e33a8551f1e30566b",
-  "@rolldown/binding-darwin-arm64@npm:1.2.14": "2aa151df31f2c0d161662d4e2e52bae5dd7a82cfa91d05a8b7d4103d4d527d5206ec11361e3bc1b028b7f0926feb530b24d0d41179e32a2599226bbd0cd645eb",
-  "@rolldown/binding-darwin-x64@npm:1.2.14": "7af9cb91d17d48f5ec1a127e1ae38d80855ac7239317734a838f0a46cd12a65dd5d6a105dfe9b0fe797bc20c4f279b742d314d64873eaeef1de3e507b4e8991f",
-  "@rolldown/binding-freebsd-x64@npm:1.2.14": "2269b1e2caf60a40b86522aa0d6b44e6bd33e044eaef3da90eedacc0869cf094ac3b4eb90864532e245774ed0d1cf1acfeedd693db165ca6a0866b30489b33f4",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.14": "0878e307341de81802382704d0afff471598fcc44056a3937af222ff004ce8fae0fff4df5d65ec377795697b37e6a8a165c64e8c6b90b563e7cef3168a038e59",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.14": "8269d7574eb31ab069483badce967131a9b79da0461bf79603248fdce025560659e14744ae2d5aa51e4687ec09c504e39e927151e086874375c679fe09210c95",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.14": "923123c1d4cb3b8bb54446d35db457861a808af57b94ad910256ea5b6c85cb5e5a354cebd54c91cde5788fdc511f263c6af4ea1cdc48bfc73881985c01a81d15",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.14": "8a3be7c9d1c500551b9888f5aed195a2a967c46b62a4cc8e4fbce413c73f2fc3b882a98ca9a5c740aac77b3f7442a644f068f56bcc3b0e39e668bd13889b1f16",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.14": "4c91e89b4b5b2b223447937e837f57bc71551a0b240d7c3d4580fdc22c567034fc4d2a490bcf24ce08249c69f8327eb5087a31a16c199e5cfaa711d46568c4b3",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.14": "a27ecff9d21961e66c1688d4a83d8b8aa56960d2790ce1cf958ef329fa25996ee2183c0072eeab265c81e2000d3b81df07b973f4bef8e4cb9fda59324547c389",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.14": "910294e27132f081f27b5ac4fbccf7fc8591eeea76be1dfe53f78b2b9b8d3bdb534ed3dda6412cdab274112804933c470cb0a763caf1889f7f0f08c76876ea4c",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.14": "24c558527abbaa31d40606982bf2c3b9999a75514183c90061c10c609d53951b7599ea4e51d9461733f72f3420177f0a53dc2d46ddea3864c4d4233be569cb4b",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.14": "f48a72f9bcdd237794cdc24ec2118f504ce6eed5263b002c2623e64d78c2d0fde49f790295ec884ba781f41459906299316844f5778b81bd9cf1f88204d48eb2",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.14": "9997272dbf9f560099cea4c72a116941d969e52585ad62b7fb1b905b5299c8522a4a6fabee159cceff4ae13cd68c137255d4e732628ce0119602433271ae042e",
+  "@rolldown/binding-android-arm-eabi@npm:1.4.0": "6132335fd68c88e798cbb87d38ddb8676eafd7c3816bc16911cb733a01669fbdbd11ce52b15b62b1a69f2fbd3deda0f531493fa31aff3cc1deb56fcea33b365e",
+  "@rolldown/binding-android-arm64@npm:1.4.0": "23b50fb32ace24fd55b8d4268b6a12a3bea0cc743d82f6fbf781efced92348783ce28ee0445706c6955efc8c9d73a984d82b31e385310b5414cb34f49903ca1a",
+  "@rolldown/binding-darwin-arm64@npm:1.4.0": "dd61f1ab1ba6cc06fb79554e27d793b92c74943d6e464a9173be856ad9656f6e7d79bff7c2867f61067ec38fd875094aeb87254bba85911f36ed84a910c7d1a3",
+  "@rolldown/binding-darwin-x64@npm:1.4.0": "ffceca7df23dca55da3e93cb1e8a1813eeb612c324eb6e62088fbd7257ac2bc67a6b871377346f14dbd9203a062f41bc8c9a022cbb82e5d5be55ee7d6e610534",
+  "@rolldown/binding-freebsd-x64@npm:1.4.0": "6b847899fc2b1d95ec1ab8162ef03be0a36f481c863220797d2d0803bb591388f56d36f3e9c627b51f3510fddde840448ecf6896c510c0c672df7ceebff1adb3",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.4.0": "31d11715170bcc5bdc99c7e39611a25f1a454f3dde61b28425c886a57e038d73b5533c72fdcce166fb25ecf11df34fa7c9282315a54bd4a0c408bb032ba204e6",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.4.0": "963a2dadc8e64b6a5632dcf9fad2c5221a7d7b9251230547f0eea890b2a6719a4360cce2a0ed64fe334f8dc775571cce10fa14d19d46816fbb025f594d131ddf",
+  "@rolldown/binding-linux-arm64-musl@npm:1.4.0": "4160943e5f83746990c69efbcfc60347e452c0a5fca16e0982c3e106aac82eca47ffcc1ab3bb6eb110ace40797007428d9e1309ec3608b660415fa6edb0f7feb",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.4.0": "7e7951e7bbd2cf27d43ea10cdad8be7743ca6e6e3cc96e6616f2603a9b6a808ff78202934f8111e19def427b1240a4bcb80cc8a0bf3d5267ca8387a378a48919",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.4.0": "adc9afd71305347e64c03cea97322977dd36ccccb64d5d4f202b5bf770f104ea607dc6645bc5ffc8bb13c1d230cb34d2a5c626e9925b62a5f0f2a0dc063af695",
+  "@rolldown/binding-linux-x64-gnu@npm:1.4.0": "6a644bd202af93d1cba6f8107398e039b0a98ba0125caba4b0a7438e2bdb5bafdf12460dc468dd4610bcd6a534adc26c48bd723895c3068231d831607cb62b69",
+  "@rolldown/binding-linux-x64-musl@npm:1.4.0": "65f79582b1897c916031d776b3485f8d2229f167b505815d103ece7796c1e8bf81fc10a0b8b6f6b31ddc82de0af330303f9178ca083e5d23a78283209d1abc7b",
+  "@rolldown/binding-openharmony-arm64@npm:1.4.0": "62854b49ab1100366c9a283e92351e583255ec71f7ce657f7bd13913394e7cc8adc4b5194e652c1ca96b7fb19d03ecd6dc5e805b9a651ebc93303d72b626f1de",
+  "@rolldown/binding-wasm32-wasi@npm:1.4.0": "8af033d148311509b3cbf2fe4784af4230c5703c7d090c27e30156bf1d3bec3d000eb8d984f17ae81285085589f5ab3948dbf544d6e632885176fe437c6c4c65",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.4.0": "4ec864791d8414fbb16a14b8ad3bb27678783adcdf6aa3acd6beedf03d2ad100ae857733f437212a588e8c5949e5fc0a4c070d2ee2bc081be5229be0b0f2ae36",
+  "@rolldown/binding-win32-x64-msvc@npm:1.4.0": "17e2b1accabae535035ab9b4dbdb48b1a6ec1909010d5662adadea757a4d179bad09fa8bfccd9ed6a52d4a9aa58d758b03e6dc39f1bb5fb47887f959649af7a1",
   "@rollup/rollup-android-arm-eabi@npm:4.60.1": "02e0a1742b32eacea5bd3f074145a0563d3ff7a8983d55e48453f71e23d4824869ad4a8c5a45a75e3bddbcb666177644f6ab7cea820d72702648e165bf4024e3",
   "@rollup/rollup-android-arm64@npm:4.60.1": "088feba3a68b3fdf9b8f6bc25b93b6373fa705fc2a8650e2a8767cd14dfb0f38725d3b90cd784bb034d041fb704fdfeed94a0cdc711b74ad8fdf0f4ccbd1e208",
   "@rollup/rollup-darwin-arm64@npm:4.60.1": "a69de43444a8313b4ed3550f2f6a756cca02baa37c0d4a6cecbe0ac1c50b76d7cd441c8ebc90c88c057f37830597082546261c86967e49fa3ed613767f54aa56",
@@ -293,5 +294,6 @@
   "lightningcss-linux-x64-gnu@npm:1.33.0": "f9388c8dda4b4ecbded0c7cf9db522d8d5c4b6b1a3c401648ca2353e302e8718e184f1989ec1fd4115a2d34649c4ab7dc1fbed4d6eff39669f16d1c3502ba514",
   "lightningcss-linux-x64-musl@npm:1.33.0": "cf6d319780572dbeaaf4b20e91f03646da4f02aa685a608ef64947dfd484ff1e725d47b09d19276bd656a49f772a65cd1ac7b51be4ba138cf7d8945a9f65963c",
   "lightningcss-win32-arm64-msvc@npm:1.33.0": "7b4b79ffdade793398df490683ae952293d332ab732cb778afa24a3bef1a44c4e71bc240c69da3fe5cf9a7d66dce1940358374a3677ad8656f30d89f2dd76349",
-  "lightningcss-win32-x64-msvc@npm:1.33.0": "8210ae52c54a72c2df4f7a4046d5db940a4424befb9de620a42732288f7b42c3873c5347427e814bf3826b9369d9d45fe2225ad42d9aea880f17432f723922d8"
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "8210ae52c54a72c2df4f7a4046d5db940a4424befb9de620a42732288f7b42c3873c5347427e814bf3826b9369d9d45fe2225ad42d9aea880f17432f723922d8",
+  "napi-windows-process-start-time@npm:0.1.0": "9cbd616b54ac29577044adf6693ab858a9f2586b590e1a89d374c0e1ad2c1269d9b95c47ad4b6c0ba49cf51907d058c1aa29c2d7946e6e69843b876f90f92df3"
 }
diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 2dc69cf46d69..fa94d107808b 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "grafana";
-  version = "13.3.3";
+  version = "13.3.4";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -38,7 +38,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VJczWGY+6bxnzdLO6r2ifZqzZCBarwUZQseZWq4+pk0=";
+    hash = "sha256-UGwKERdfMikqyA0KOPuou9pWQiXBQqeSIpR31JQIGZY=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -58,12 +58,12 @@ buildGo127Module (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-BONjdYEMqnywExr84Cp4j2lnFG7DILropD1cl0+OUuA=";
+    hash = "sha256-NfHuz47BEZWdeYhwRD1or44V20Oji9p6xgWaryN1Opw=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-jfp8PiQtVloE7LIiNCjkDnp1gh9VKpcNWnyBDlJlRIo=";
+  vendorHash = "sha256-LZoaP61Zdvr4jY/QzvOe3FeBOuGMSb3Ipym2DlIdiow=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
