From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2026-12-19 -> 0-unstable-2026-12-26
Date: Sun, 27 Dec 2026 05:44:46 +0000
Message-ID: <605528.c8113129860@nixpkgs.nixlore.dev>
In-Reply-To: <605528@nixpkgs.nixlore.dev>
References: <605528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605528#issuecomment-8113129860
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605528](https://github.com/NixOS/nixpkgs/pull/605528)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52063199930/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 5a51a7ef614d9e09c3a6e176facdd7923162a836 → 5a51a7ef614d9e09c3a6e176facdd7923162a836\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 5a51a7ef614d9e09c3a6e176facdd7923162a836 --head 5a51a7ef614d9e09c3a6e176facdd7923162a836 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/do/dokieli/missing-hashes.json b/pkgs/by-name/do/dokieli/missing-hashes.json
index e12cfdf61fc1dcfe7c2ba14dd1c51de117b4d09d..d96e4a495fced4e5d0a8392771c64d32197dbc77 100644
--- a/pkgs/by-name/do/dokieli/missing-hashes.json
+++ b/pkgs/by-name/do/dokieli/missing-hashes.json
@@ -1,18 +1,20 @@
 {
-  "@rolldown/binding-android-arm64@npm:1.2.3": "5181b7152d6b6d20e219fa5a3dc57d258c146f1e41d4c1441482b134a29096d104002cb28f5762029556285c781d829ba67a6fdce842a7ecdae2f9b12ab3bc24",
-  "@rolldown/binding-darwin-arm64@npm:1.2.3": "7ff0488b1b7acc8ae6c8e20b15811b221226000ae8560ac2334f28ca07adf1da6a088804d67cf35c4884779113ab34858043b6fff93f7579fb41675aa22bb685",
-  "@rolldown/binding-darwin-x64@npm:1.2.3": "6b09cf6781128651bca9bbe2ea1f9de129a64717e191c7245140c0a12185498b03e248b0b4028d7dd92f98c22dc282bc44d544edb79a9508c94723d865b966ed",
-  "@rolldown/binding-freebsd-x64@npm:1.2.3": "e52524ae9120e6da7cf85bac985a50ba9c9714aaa34ebfdafb421d94b543de410217a11364ff048acdead2f8c7df24cc17a0dfef4f6f2ccc21e0bd1ad9f32eac",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.3": "bd27b41ad476b6de2455108b857a627b1df0f47eb885205a9a06a60ea670cffe8b366be89acea13cbc7a55b387331509bcfef2cfad0cb25faa0c1db450e9dbb3",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.3": "cf5bd6b0064274cc49f0b720da71672783a5e0cd4820dde5f3475bdcc228c3315791f597d5a75b5ae9d8ddde41d2c81ad67cc6a99c5ae49039fffb54cfcbc764",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.3": "740ebdac1f806a279f4128f99060e44d6cc4f00a9bed1dc70637aab53d785e96be7a1876a74202268bf73cc3a425aa1f1550da2f86872bbf49cbd46edf09b6d3",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.3": "704536b8de2c6d680153874fb57016c1284d297d87b166a696e53f1af1d9d0176cfc578252b588d7e59849309d71d638f73c6163c3c0714335e8993b8ff2d97f",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.3": "a29de0fad1238e97e7700e3df3762872493d0557977ee9e15eacb9f9d3c9c0f29b110d858881eb4bfbf9b43f939bb61687bb33760f52ccb3acad2e998f66a283",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.3": "a048e32713eae7513d0f68ad675087bc86ed57493d59cb9920bb10f2ad567adbe9fa3e82e786705d2cb26d820ff98b48cd13abcc069e7044a593de4b8b795a9d",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.3": "0b73be9ae16942651c9060ffdc2146677151a496159ca301701174aed4400e27eda8de078f649efd670da3ba208b0429c0130bf627d37c77ff3f23d97c78f6aa",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.3": "5bf6288cbc11e96fdd9dae69dad2828535df0da14ed64373bc80f813b1098f61e7320e6448c36bc573cbd9119cd6855a7e13e76cf5bbab42d9d1586a8a499647",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.3": "7a1dbc749f69f50cdf71804bfe8e6af8880b5d9f5c7f8d2e9fb5d1d8702e74b09471b6bbc1bb81051812f187298404c5f46d4bcbf92682a4d0e9a37d850fbed8",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.3": "5281bbfe23a6ef1938400ea0e1803293b54364489cf1b43d49d9fc346d0f258cec237cc112ceb8539190d7fa12913f6ef749a75b655c8b5bb95ed1ab4830c4e7",
+  "@rolldown/binding-android-arm-eabi@npm:1.6.0": "501ff1fff5c6aa229b8a7ae69ccc7e7331a31f2d3fe321c96f5db27db453fbb0c765218a2280e2d72e69bb9bc7612bfd2cf578e38e51a10330e1df62b43b2c86",
+  "@rolldown/binding-android-arm64@npm:1.6.0": "5d76a9cb675422eeaecad1651522c3e1bdbfe48a9c25578af6ce89f9c7373c4f5c72da5254b4355ef4fc8a1ac85825ccbd7af6ef31649384063dea3f8648a712",
+  "@rolldown/binding-darwin-arm64@npm:1.6.0": "3592c30e37d30382b692071d87451626a7a275ef25216bf7494819084b9a49603f0da213b43989d028481dc2488c2d017960372e29284f76c9c27177e0563cb4",
+  "@rolldown/binding-darwin-x64@npm:1.6.0": "87356be026c73570babb07a46345663638a42f9fca70d44207ebc5e53e703eae3e6d812bfef08bbd98eca9bbebbefa9bba31efb68fd689bc7b253f53a3b26338",
+  "@rolldown/binding-freebsd-x64@npm:1.6.0": "9903ab687f99a9089c84dfe0e801f4476d0b6d5973bcecda194aefd5b3c3bb7967636dbc17b2a80969ca0293cd6903c42ea14e1ba72ee4b45c01615409a315f3",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.6.0": "aece0ec6bf543d020b007b993c2c898aee0207278e1d57535acf92e072aae42efdd2548afc900fd026947bfb9ff1664c575fed2b4fc948c6d10a8bb70427e6d4",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.6.0": "f0313c1b6d296a5b905f9208688172e569428990c3ef9ad7e2ac29acb37db491b64e267304a4e5fab2ce2752be1e8fb7700276bc6eba8ca7fd7ce05dd77b13c3",
+  "@rolldown/binding-linux-arm64-musl@npm:1.6.0": "d4183ba3f6ff5741bc357bdc2337210e6d2c859b2836cc33493b33a3b673cd574e6a5fbaf7fd7118a9df0a07e810450cb28a6881c4c7dbda78f9e0605e7f8dc3",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.6.0": "9b279014787799ae06bab6e3b6de13e1722944d24bfb88d008d216e4bbce30e4c2f5df12b0e8acdfd8b84edc3b6ca95bd1770ec942e700c8b5ae21d04e3a4fd8",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.6.0": "4ebff0af37d3ac10f6dfc7bedbbb1edcbfb2704c64fa2b8428fec96bffb3f9dae50835309e1d1a71480ec092e09af57913a2de1615aa0a619394329abcce3466",
+  "@rolldown/binding-linux-x64-gnu@npm:1.6.0": "9156bad4c62176b95a46fc233d60293355424c919e386e461203eb1756db54347a8d16fb985e3fba68931862736ff10379025f9c8aa4c1421ae0d2ab39d0ac68",
+  "@rolldown/binding-linux-x64-musl@npm:1.6.0": "6c900dfe412653ae6a9bdc0c41ffdea1d2939f572f5c97cf40978fe992ac8efd7b4bf3d962a581c4945e8b643801a2ee0bdb2e797f2af844c387df62323af044",
+  "@rolldown/binding-openharmony-arm64@npm:1.6.0": "37d5b22f8a60db8eba2f0da7bf0315c40cffb21e7e3a1e321e25c0011285f23efc796a8d00aac197a4fc9d6a1b4afce58d19fb9579c506c0cf8923efa961c0b1",
+  "@rolldown/binding-wasm32-wasi@npm:1.6.0": "3bfc0ddf3c8688ba89c142b982fe73f2bbc30c43c3263a4da744c959b437ffdd728a9e7d82acd68b29cd96981882c8da28b118948948f0618d452e4395ac5a4d",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.6.0": "666a27516f168c02451f2e29d58b07c28f81dc6b7bc716038d674b09293b94fd35470a33e67de81e27654deef57969d8463c09bf64eb35a348b4402a0fb07770",
+  "@rolldown/binding-win32-x64-msvc@npm:1.6.0": "392764db672dbebdffa8cae0711a8b23a6beb7c3b88dcd3779738ca3dc6d7d33fffe016d86b0a839c1226e3daadb2fd274d4fe8fbd9327fa6af6ebb4ac3f4645",
   "lightningcss-android-arm64@npm:1.33.0": "46c40a0474a7a9ddcdc33e0ea634912894a9360b6ba6f2bc42f1a817d16992784d2fe6f421d293a90ea94fb481503e27fdc54f0540de0b41d7028fe9e9c9e56a",
   "lightningcss-darwin-arm64@npm:1.33.0": "398b770e33f66db9e4c14e4a45d0e93fa59644bd29ce5082de79ee9560a5946321ac55e896aa7fb3f177d218bef3f2dca530e209a857f0f066bf3296f5dc0742",
   "lightningcss-darwin-x64@npm:1.33.0": "132bdab8f7b66dc99730f1ccfcb882880e411420e3f9ca764c348c686112d75962d5d7e928f3bbce7088c1be168d00ea8d722fd909033b807eef191b5a2832c0",
@@ -23,5 +25,6 @@
   "lightningcss-linux-x64-gnu@npm:1.33.0": "fa57a09af3340dc5f11fdbff820fbb7b08e306e69350a500b523c88f54c1e3a40b3785fed6043d69e2e18bacd4b72410518c9b817ee987c704a80851d9201e45",
   "lightningcss-linux-x64-musl@npm:1.33.0": "4b0cad846f8fbe4ec321a45ef9c0d02cf4277980ac34dcfc7b422b34381e7cb11512819401b01bf029d10aa0fb8a35906ce850ba38d9f43605917ccc9b0b5d4a",
   "lightningcss-win32-arm64-msvc@npm:1.33.0": "5e4b58d7a41fe3c37ce2af7b1a95c3722a6064a84fb6286ba2cf1106651223403b5a5863ecd3eb8fb9732480e612e30d786b859329391b0197dffc88ca18c953",
-  "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4"
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4",
+  "napi-windows-process-start-time@npm:0.1.0": "08a3d3afa8afcdd84898951c9f83bb03d23127746c2d1300a9236852ae846c183304976498201848c4017bab89f5dc8dcae11342cefa452fd0ee5be4b9c0d0e1"
 }
diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 8f77f2ecab2750310fafe4bab2ec11d9efd864cb..99090b99d5bedeee3398c12e9c90c4bf5fa1f119 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -14,25 +14,33 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2026-12-19";
+  version = "0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "13e1da17dc7b4990c6ecb94bef3a3b66efbb27f8";
-    hash = "sha256-rLp8wan0lK1jWSNhaLfhriaUls/QRz2SUN6RKRFcOJo=";
+    rev = "c647b7cbc205a9797dad4c8300891da8f49c63a8";
+    hash = "sha256-BMWp4QO/HbfbQWkTgPyEUdOqOOil6wmJJMvDQg7qAVs=";
+    postCheckout = ''
+      git -C $out rev-parse --short HEAD > $out/.short-rev
+      git -C $out rev-parse HEAD > $out/.rev
+    '';
   };
 
-  # fails in `preInstall` without doing this
   postPatch = ''
+    # fails in `preInstall` without doing this
     substituteInPlace package.json \
       --replace-fail "postinstall" "dont-postinstall"
+    # replace commitHash with git rev instead of adding git to runtime PATH
+    substituteInPlace webpack.config.cjs \
+      --replace-fail "commitHash = exec" "commitHash = \"$(< .short-rev)\"; //exec" \
+      --replace-fail "commitHashFull = exec" "commitHashFull = \"$(< .rev)\"; //exec"
   '';
 
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-ymqoLFnVKyxko9CWBilNucdP+KXquSwcvzcae8omQt8=";
+    hash = "sha256-BLVHpP3cqHvzFRp1GKAMWbj/qkeyJ/qrhfmxGC4GCiI=";
   };
 
   buildPhase = ''
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 1 package
- `dokieli`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `dokieli`
