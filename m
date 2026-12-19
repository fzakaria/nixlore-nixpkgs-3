From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/54] home-assistant-custom-lovelace-modules.advanced-camera-card: 8.2.0 -> 8.3.0
Date: Sat, 19 Dec 2026 22:24:21 +0000
Message-ID: <604828.patch.92a7e645bdbf@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/92a7e645bdbf36ad0a745ac61df0dd08e39a4476
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222421.DYpeLBRQj7N6wLoFOtEDELjVk7sjsOJve2tIVgqidjU@z>

Diff: https://github.com/dermotduffy/advanced-camera-card/compare/v8.2.0...v8.3.0

Changelog: https://github.com/dermotduffy/advanced-camera-card/releases/tag/v8.3.0
---
 .../advanced-camera-card/missing-hashes.json  | 120 ++++++++----------
 .../advanced-camera-card/package.nix          |   6 +-
 2 files changed, 56 insertions(+), 70 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/missing-hashes.json b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/missing-hashes.json
index f1316c772f75..5973a10b15c7 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/missing-hashes.json
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/missing-hashes.json
@@ -1,24 +1,23 @@
 {
-  "@oxc-parser/binding-android-arm-eabi@npm:0.140.0": "dd125ec6febd8350041bd1f921317c9ea6fb86bca548ac000648b7141855fe20166ce3f42ab29a5ec5d825e21bc3a7c138189c55b474bcea435caa7f8cbe6855",
-  "@oxc-parser/binding-android-arm64@npm:0.140.0": "69217b212322276662d9e2eab58bb1c1021be72f86116f0c1dad0ecd2d2e6907d3d3a75aa52bb5ae605033a55c6c5a595338cb1b50c205f40e43da92652fd20d",
-  "@oxc-parser/binding-darwin-arm64@npm:0.140.0": "6379285bd75a72b149ee8eab155b91f01b2733af896b33097a8b0352d380e4c4cdfcbc068f836785c9086b8788de82e00d68c1b8936d82fe4e478e0fb9cc2f01",
-  "@oxc-parser/binding-darwin-x64@npm:0.140.0": "69818e60f5f3c366d0a2dd60553d6184f4c217dd0c39648f6695c61f60854b2d4c7699d911b33d64b40249645a807e4f5660d2434a00c3488664a28d73290ad0",
-  "@oxc-parser/binding-freebsd-x64@npm:0.140.0": "ae7817cb9d1e5b4b4177d13071ce0325cddec1b0a3d79ff2f5a49c44483739babecbdadcdac1f1198b2a50c3058c1ab71962022d623eb3f719259a64d4e2e3e2",
-  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.140.0": "004ef7ddb4610783bdd6e20e55efc6f0d6ea845ae6bf2da8a254b9886b0b5a63cc5dba13e3ff99f7e4711fbbb45baa275de8ccee6ba067fdbd63a0182dd4f42d",
-  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.140.0": "95f4cd9c618d9ad9a63dfd3907820449d2116e4399be68fad3c2731ee5b8c4e82a8b11b3bf8c5bfb6c60baab523a9a2140bd7f5729206db45eca0fdf76694748",
-  "@oxc-parser/binding-linux-arm64-gnu@npm:0.140.0": "359a82e6c3a42283fd9c98c5066fd8a6f622db7435586f65baeca3c42329c5839c162180d7e931c3ac7a3cf9e5dbf666e9dc1c181f02f01afaf691c137be4fc2",
-  "@oxc-parser/binding-linux-arm64-musl@npm:0.140.0": "14d430cfb36ed45482979a4a60c9c50e7613aa724e76673d5e5b28bbcce493929e6f9a14f409a84c5e2ee2bfa3269cf2204db0077e8a292cedddeee26a9562fb",
-  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.140.0": "1184b8c29b6c6520c0e232354f825fb429e5cd5b944958b4bf91cf2438434107decc927587a429c0b9bd0cd4c6b9ca5bb2674a6a55e89a4f7f3659435f30bb42",
-  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.140.0": "b2d939682c78b87c47b8e4c819edbe7a435868f83ac22a5c0bc4a59542ff73fdfd456703b99f8631cf3aa922308fdb21574cf37c8b2d3b81d34423902e68ef89",
-  "@oxc-parser/binding-linux-riscv64-musl@npm:0.140.0": "0e1184015f6382b75466a4287b27b51c2e06c73aa00ae7d01aa254606641a6fc6915070b44442725547f2140929654957d06e7232c67313a9cc50933aca32f62",
-  "@oxc-parser/binding-linux-s390x-gnu@npm:0.140.0": "2bafd97371cc1c9067f4eac0e2eb007329eb4f98416ed87d911230d40e480f1bcb5e9f967f0d4d45f30862eaa93c37f65f9a8f084381b12e79a5d612df67d4fd",
-  "@oxc-parser/binding-linux-x64-gnu@npm:0.140.0": "c4f70f850a11959e7a83c819d82cd4076582d0e20908bf9a7ae26a85dfaf9e62b7fe1fc4d9d4e0557e8edb84bda288b6785496f0c0947253afba493517b87811",
-  "@oxc-parser/binding-linux-x64-musl@npm:0.140.0": "2f8017a1bca847f993bd724d367c51df4e56f522a15dd074cf08a0b335ed99f97758bde9f73e2d28e421a06cfa3767f18f0346a75c83be3054ee1ebd1739712d",
-  "@oxc-parser/binding-openharmony-arm64@npm:0.140.0": "4503c635e525622ec733ab3ea2cb586f794a9fdae1d010340c349145eca5fae9e3f3a0087b40bc7a23b8581ae22f7536ea97ba82121e3dd30ee258f15539a13b",
-  "@oxc-parser/binding-wasm32-wasi@npm:0.140.0": "720724d96b1ed069242af8581077728baa535e4a7188702bb85e2e2049e8b71bc23a69c21bffcd07363f80fe45485219ae4f54efc759e39de20772499f238302",
-  "@oxc-parser/binding-win32-arm64-msvc@npm:0.140.0": "c631dc69128edd8a72bcee6ab917eea5931e10d5f7f854620bae82771d403baee8d36e040e9858e9f8d52975b8155bf6968d0a6a2b7e0da4f416e36298c39516",
-  "@oxc-parser/binding-win32-ia32-msvc@npm:0.140.0": "19da93e011aa7868608819a3270e33f287a6c7c36cf65e4c472e6a96556b0bcafa206c7a86cbbdd6cc9066529c1a81bd92ae9c560cdd18e92ce1c4a82b751b6e",
-  "@oxc-parser/binding-win32-x64-msvc@npm:0.140.0": "49309efd93f6def968d069c008b3f58788036a2d609194d09f307d937fa5c23bc01e9773494a69e73efca8f52be1ab63fbbdcdc668b5ae28d591e3fa87dae8e5",
+  "@oxc-parser/binding-android-arm-eabi@npm:0.154.0": "673347b72f705cc315022bb2f1c581cea4fbec50402d6397c0490ad6d297d605d55a05378c9674c6f5663bd510e3ac3a0aaa50a5a7a84676af681186e2b60381",
+  "@oxc-parser/binding-android-arm64@npm:0.154.0": "7a7e7baffc0e8b6fdbb02edd9d08757d3c7e0d52d8f763252597d00b615e9d222996748c7883bfb6be2125047ad8a5ac4b0d91c395be3902a98acdedee2d3832",
+  "@oxc-parser/binding-darwin-arm64@npm:0.154.0": "2b8b359bd30b260ca03e9613821bb069fb901f52971355a77946fe7d1618ec670047485f8baae0180459d8785af05b616a988c00f7956a68f62279ba9a382502",
+  "@oxc-parser/binding-darwin-x64@npm:0.154.0": "0554181c63d6da71b4048d97a6ef2506004cf504eb08f0429b0cdc81d4e597fa1280f38d192337e87f1235b7dc5ae608ff32e8f0424529ccf0d776c50ee2b927",
+  "@oxc-parser/binding-freebsd-x64@npm:0.154.0": "fec22f68b70aeea9e7b6c69d71b7292f15e001a26a5eb20efa257c69ba8169312353963731e06f8b839aa57a6e5a6b2296fcb6f25dcfa29f81b5e852a3b9e58d",
+  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.154.0": "fd2ab3efd5562abb7693d742ed83e2d743268a04503387e7f15d7a4965eda6e8ef7cc96e91922287dc44762086606779580cdb3f94665699d7bebaeae9ac5cbf",
+  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.154.0": "963b03dfad5e6930c513b71c1a67adf3a95de84b4d14dd874604e900d8835604ede55defe1b6115eebd8c130098ac9406f0cded359ecccf4d4b6a16179bc1758",
+  "@oxc-parser/binding-linux-arm64-gnu@npm:0.154.0": "33b9a5b597a018d95a1f245110236319cd35fb2dbdf8ce2e0db35045dd251707b940af84d3c86a32e4e3d761dc4bc994d5dc8db69d9649ca40509156986dfbc5",
+  "@oxc-parser/binding-linux-arm64-musl@npm:0.154.0": "1eb6ae9801f1619902c3fdf59f08deec1aa2d24551455509ad5abbf765fc8e719cf13308a0e10ace5acb52f7d6b302ddf3e18953837650a7f75e5c388d74a406",
+  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.154.0": "0d4f7310a1d42e952f97d03ad454f366fd30815efd518e581c0623f49109cf86f0a17b08f1545e8c88e7fe790d786f9667a16232dfc53c4130cce518e159ff32",
+  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.154.0": "7e0d55b06b4c15ba109a0035930c84c081a55530e0135a30bc4f9f89627483a333060a7fc0bd484a4eded32608f3f7dfee0575c4a487ea8b39e710c2ca553dcb",
+  "@oxc-parser/binding-linux-riscv64-musl@npm:0.154.0": "2ed3fdd7be7d50db3f360d8ac7422de6c6a18bfc4092f1e7eaaf3719ec53839286fd90f9d585f11cc9c0344ff569ed47fdc746c5ee1d40eaa8cbb1a05f910a42",
+  "@oxc-parser/binding-linux-s390x-gnu@npm:0.154.0": "606a1e0df0cf9aa0a9489f7b87f500d19e5ae87b86a1fb502a13f5bae33d01fd93470c8c4869383eee46a765a7fe08abbc846caf5cbc729b0faf59368e90622f",
+  "@oxc-parser/binding-linux-x64-gnu@npm:0.154.0": "fca926abd18c4a5cb4cea218eebe704a5b1cccd1359a03ab2d7ea344c7c27bf6cb35b27cc5aa0fb555b3610716e175c47b180c798793fbb141b6a0b1bd601cc8",
+  "@oxc-parser/binding-linux-x64-musl@npm:0.154.0": "d4661631cb5e21cbff1fa61ea3c60cf71e10c354c491356866b192a0ac2d6d8ce75ec1294c8d8a565a5e95187303c98921c8f35f525f420b34479dc93e4c31c6",
+  "@oxc-parser/binding-openharmony-arm64@npm:0.154.0": "5f80b207270e27f3d8367103ae0e1b86c79aeb409ec44589a58d690271b2066c5be5feb415214419cb7a6ea5d0b0f673f7fbc4e7dae983a987e387fe98c7e6ca",
+  "@oxc-parser/binding-win32-arm64-msvc@npm:0.154.0": "9122c611cf95401073bbe39a496a5aa85935b24c3dfc65a41fa75a0a2f02a7a47335d2cfdbe8cef39bab009ee7c3f003b2c62e3f665c892c33d6de4864c66ed5",
+  "@oxc-parser/binding-win32-ia32-msvc@npm:0.154.0": "0d59ad3cd3781bc83f4100adcd041aa6cbf6675b08d4c2169c037fc7995766552b5e77f9d6505fa237e4029be73140475e7c5872fc308aeebba1cd0a35487126",
+  "@oxc-parser/binding-win32-x64-msvc@npm:0.154.0": "bce69595bb595528a8a3161e550b9971610491ab4c678a381c800aea8c5aecc9cb546419e640e2138239d29e54e9d3baee727da76b05755fcf160558501ee5c2",
   "@oxc-resolver/binding-android-arm-eabi@npm:11.24.2": "4d86cbfd540ed613c61630c58ae2818800569929e7c8b7a0ad208001b4dc6f0d772b0a87f37904a3d80690587aa7775a783aef98c346c683724283217483667e",
   "@oxc-resolver/binding-android-arm64@npm:11.24.2": "9c6604145ea92812c23c2052dbd573bf47ff60a7e03bf41c76d62d097e398374a6e5aaa18dc4279cd47e64344b20c549fbb5252ad58b12a516656c4e732ae733",
   "@oxc-resolver/binding-darwin-arm64@npm:11.24.2": "5a9bed894d42ecbb31d2a5c592910672f791d0aece0460471c6f6d6b9a8f7919bae39baa76b3d7ffb0fccae436895e9393aef32c61452647a6efd4b0a3dcd4d2",
@@ -50,35 +49,22 @@
   "@parcel/watcher-linux-x64-musl@npm:2.6.0": "9aa3a06af35f81d02936b8d5ed58aa82512e2d9e1883cf45af9948dabc004cc36be8041af6948b6956dff7dded2f82459a18c7ff12e02cbc55ef63df92c96785",
   "@parcel/watcher-win32-arm64@npm:2.6.0": "36deb76930e491a58781a74ea5e2286926161cceb7087504a9d117488ca0616e70c3061d690d18a7d0b597e8c2f3714063921c1bc4b59678d8b27742e4d51c1f",
   "@parcel/watcher-win32-x64@npm:2.6.0": "6e6646f910898d13792a02e81beed0e2f09125a4ed3e6545521e9475fd672a163f020d61af4a6d3c936acf773fadeba7d3edc3fd0e75ecd47527cf0c14bc77c1",
-  "@rolldown/binding-android-arm64@npm:1.1.5": "c94d067b3c923a79e59334cbdf0ee6ab67257beb4357619fd6366233fe5e8ef2764b298824209cacc0a42084ded1a76e19c9cf64bd8c7896e38066c2dc586b22",
-  "@rolldown/binding-android-arm64@npm:1.2.2": "6f4a276d0ae1a8393e0d751154bb4f9bd6b84bbfb6a66cba5ed31e3975b42d3391f381a94afd29aecfa5efd33344bfc325a3db2b07899cfdb2d80a0569229def",
-  "@rolldown/binding-darwin-arm64@npm:1.1.5": "f397d75fe0a37c4c2f6251002e5d569119b2f5d3e103a65263c58d8c1565952a4f024cafa1847dc57e59a4b0adfca00124660e6bc1782c3f239d0c7f9bb993af",
-  "@rolldown/binding-darwin-arm64@npm:1.2.2": "04455477c87d7aa113cf660d54b9b32c9a6236915dc23aa01a552a3bd367a24347b54339bd3ba82de20f5723afcef1388f5aa749cf460e14b747a880a8191a99",
-  "@rolldown/binding-darwin-x64@npm:1.1.5": "86b35e4c3f66677bf27f7c122cae56620b2f738c4e25790094b6887e0d516f26633583198741269374f516ca9b1a677b1ab2ff5d1ba1af7b422a5c37c4e5c548",
-  "@rolldown/binding-darwin-x64@npm:1.2.2": "f0d6d7ccf5f1111e9a121d6609a7cc285fe9e2e656fb7dbf3f9dffde52d6e1985c194fe0c679ace07d4ec8cf76c59824f8867673e062aaca32e456d3d44680a4",
-  "@rolldown/binding-freebsd-x64@npm:1.1.5": "19e082714aa73d5680307895de7252167e65871800a894a727e7e850cc1c88d7b1599305ac971bdf153dcb41b95b50416a84e6acb9c835fc8010e661fccd6db2",
-  "@rolldown/binding-freebsd-x64@npm:1.2.2": "11e7f32249e64130d56f4b562809037fe03ae0892c1dfb6ad1c286d8bcb1b0d63872bbc7ceb531ca5483522476322d5a49b60db6b2e3e82a5a1d22c527f50ffa",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.1.5": "35b3fe1b43bfaff92b83c3c5aee76db332753455594af09b4b03a627517906b63202f8210567f74ab5f48869d48a409910df7f7a3b6177b03a3fa422ace4bc8a",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.2": "c933fe80b29d5fbd60d78fdc584d1d720fdfb218af18fa3919c5b857fd939960e294dd1dac01649f763fa992f99a5b980ce12181aa4fc1df431199c8f5e372ac",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.1.5": "5a411819a8c20bbdc676eeb21a66a30dff91b9ce8d4331c156a2486e57fe32e9c5fcf72d03b1959f7369dc8d4b149e2702c2f2fe6523b22ec8b9fc705c01854a",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.2": "e35fdb45d18f622d7e3b2d9247610bd9b81dc769f2ec66c563e1daf0c2c9668e3fd3bf0f2fdca52ed5397aa57ea5c45194417a1d0b85b1a7f7075ea5bfbebe7c",
-  "@rolldown/binding-linux-arm64-musl@npm:1.1.5": "28de26f3b6ba526c54384ef22bb693331e76d43ebbc2e73f88c7d0136624864edf94583706f312c48ef5e76036b83f3f571d2289f97f0bd770b850f861048b1a",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.2": "cddf680dc9e5657a5bb875f94aa5efd671b87d998ada6ae0954f27ce0689f49c7cc7720d7133c0052f682ce022d1bf31162fc74b3b138ee6fd129135781d88b3",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.1.5": "e7d6c198de775b576378108ec14360c65891923dbc1e31420914734a726a858821921dd417dc1440d4f0aa348276b3ca497d1899909cc000ee1a5881b7458856",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.2": "675992841e30b4e8532981bba8e6e81f9461c7cc380414edfb9b8b9ca4feb61940793b7b6d3902ae8c2c290e0a919cedda477749a03c1315d88b88c60e0106d6",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.1.5": "9cb65cb7523934ef5b97e9db1d10ec65ba3ef854f60e7608977d3c2b724980b102c866e297db1fd3b05b1240aff3c75d4069e85744a45c55e56bc32efed306fe",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.2": "2495a694379b661f3cf2e74a275498ae8124acd0cf7690ea7ff09a95635e749e7d2a61571170cbd0e9b6c2bf2e94950b428a1a6089d4f27f53d779c17472aaef",
-  "@rolldown/binding-linux-x64-gnu@npm:1.1.5": "574709c6466876443986529d4865762ed6624482be96a94dd154a3cfed4ce68c54fecea3498f164046a604593d857a6e0d81f9ac229b3bbe4573ed73b20fb270",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.2": "5a45b07107c5d6d5739a0f694f83f6b89bceff2b95bedb99b86eaa5967ca4debf8530d7270280921b6dc5f7090902dfa45216159e7d8698273f0e15609b970b4",
-  "@rolldown/binding-linux-x64-musl@npm:1.1.5": "0d4734e4322eff798037f9e67b05bfa166408ccdde6fb2add24d59ff091a32ec845fb13ff9b9462bb77fcb4d7a791e9a2c8a3ee3e16854d3d642a4ce69e5e805",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.2": "1d7803bda2299e88bb00bdeaf89b310a7450458eea08810d6fa47b3b3deac37251a613c4393173cb15664b914505434ea5136f48515df9aaf02d90c78a51382c",
-  "@rolldown/binding-openharmony-arm64@npm:1.1.5": "3d6f9691c63f3b1992bb13b92b51925d24a6d6c65b20fb01add210fd1601f407f7d9448523af53430bae70e0f5af38ef8be106f4208b5470daf6e2768961508c",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.2": "59cc5b1dc9e0fa946df04c595329b80c1747482281e6dd0a30d15af5cf07e10b66ba93a23e910af0a6c90d6e1bb4ff4c546b791cbb05f5bb12ef4f84da7c37f2",
-  "@rolldown/binding-wasm32-wasi@npm:1.1.5": "df056f3085b7eef23b6476c61e7c81b22eded254d14b388332f57d08df5c834e11cc2ab90c9c506c62d97d3797ee4b7347144d48eb2e8355e9913ae3c3e4fb2e",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.1.5": "d75c654eabc4c79948ed07a539841878763367db4da4ee74c373ad7bcc7abd8fc7923e94905d690e42edb1a12c7cdee15262bad31510e87e46798251234b3751",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.2": "4b708c87ae96349be1aa299b8090b8e035762c919f7115d94026e6a6ccd3c6e4bfbd5a44bdb9681521634530e26df0dcfae911cc9e589e369b263b74749828aa",
-  "@rolldown/binding-win32-x64-msvc@npm:1.1.5": "95fe450d126ce37235b184d6724b9d39bca9525b8aa1bdf8732e1f42781177b55eeaf92cc507dda9af54f89fcb1697059feda9a407b4903688bb6b6065028796",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.2": "e9e57feb8170effe69604595032af6b534d4f6b0645f1613b904525c65e899167b8f233c4d73adab558cc27b239c318f9378f5867c8cd2ee9fa8b5ceaa0fa729",
+  "@rolldown/binding-android-arm-eabi@npm:1.2.19": "489a5713a6d0fb5c7735695134949916e36ed2a2d2f80848ca2b3907b15e961a63fafa4b06639c79247e6ddb676e3f6945cfb700fd8fd7a7611db75293b9b32c",
+  "@rolldown/binding-android-arm64@npm:1.2.19": "d6ae17aeebe4d23049d7f509f99bbd11772816b384b4eec47de313847814bed5a5dae6e08e3fedce0a676b1ddf328dbc6a7ee31d984a7c6c7faed208051afffd",
+  "@rolldown/binding-darwin-arm64@npm:1.2.19": "1fca929f608e0139761e03984bdba342a8cd82dc16ce1e849cb5fef671f2576c37b915a6d595fbd4b9c66c00457ccf4e11f81a1289c334925165784fb9598cb6",
+  "@rolldown/binding-darwin-x64@npm:1.2.19": "1df5a2bf289330b9d074c9d592cb43c414f48639aae22d450a6e373a9f38e7ce52b4a21c4f8e7f8b28dfb182696b874454f39a5daf09bf0b83b88f3f9a38db29",
+  "@rolldown/binding-freebsd-x64@npm:1.2.19": "18b7f5ee463a4faf49c393402309b4a679376558014fded688f8fd92a47feac67260fba10936e400d61989f0ee3c600978cff5b3edd8cf40bdf51c53f4e88213",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.19": "700864314cff20ed86cac72817dca5eea9577cbdfa3c16a2af0f6bd6e558df57c1ec260ff217abd07d19a7543e6cea430b466e7e2e807a615829186f2d8d8836",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.19": "25ddcabb71cfc4be972f5c1c7d5627518744e10326be9aa4a41ca2df53fc113b77fd435fe40eaa71b6796b4ef8fbcab57ecca0451f6461bce0fdcb5c5829688b",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.19": "9745e071e40fabf4c8a4d0b08bca20a03bccad62098e9b4265abc64e3e13688c50c9231d34faa9c43f2abeeccdbb0dd2aa0b8ba0c749cda1a1cd5f527fee8109",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.19": "e6a4675ba387391adfd8075e446b109a8de51f1fb9e82ef26f29f97961cb06cf5ebfcc1e8d00eecf0012a450599aded3a4aee0320bd5a6133a17320f481aadf3",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.19": "7a1e1f5c0cd5913befdb60f3789744d54bd21a0eed6c424363cd5bf1b2d8c7c6e6c50c40d1f9dc0375802f9711c6da104886451015b4105d6233e5334040b210",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.19": "5901c89fd0c8d56e1f3b56fe770cd032cf470cbe2fac7fc70045b0bc59d9253f34d4c542797685cd9ca5cc32f20b3b109e5499df09492f5075e6f84386b70983",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.19": "68b08167a7c40536abc79d46a5f81a9febcab0a4a28f4adea8024904691798f0141d87074558ba82e8053fba32a896ba414fb13e31e8124c525c915bb8b0cab1",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.19": "3f77c52c3b26d32fb3aaacbf8f7359f5f355731a0abe0f3e3909dcc14c920d8e84bfbbef2faff48cd60c6b844c38f40c6d20d5b5699ef4dc47a5fc2d052737ff",
+  "@rolldown/binding-wasm32-wasi@npm:1.2.19": "8f5d39191de1d68a5c4d7b1a3dfd457da38cfcdff5f4ab1487a20f2a8f968f0eca04a152b9703ffd3e14b1fc9924ade668fdc8c9ad01d40e7a6be83e8f8a95a5",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.19": "f9178ac1364799ec892c5910bf9f0df132879005510e87b662dc190dcab191afc81d12b4fd6292ef2713f7130028efa00294bd813738ecd5bff1c4c22c4d9201",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.19": "08a767a59532ee116b238594a2ba9ba952dedb6c7067737315ca2f43b1967be8bde12b7775527833d0d6c3c78ef40b9864fec450187db82fd383111e13755b01",
   "lightningcss-android-arm64@npm:1.33.0": "46c40a0474a7a9ddcdc33e0ea634912894a9360b6ba6f2bc42f1a817d16992784d2fe6f421d293a90ea94fb481503e27fdc54f0540de0b41d7028fe9e9c9e56a",
   "lightningcss-darwin-arm64@npm:1.33.0": "398b770e33f66db9e4c14e4a45d0e93fa59644bd29ce5082de79ee9560a5946321ac55e896aa7fb3f177d218bef3f2dca530e209a857f0f066bf3296f5dc0742",
   "lightningcss-darwin-x64@npm:1.33.0": "132bdab8f7b66dc99730f1ccfcb882880e411420e3f9ca764c348c686112d75962d5d7e928f3bbce7088c1be168d00ea8d722fd909033b807eef191b5a2832c0",
@@ -90,22 +76,22 @@
   "lightningcss-linux-x64-musl@npm:1.33.0": "4b0cad846f8fbe4ec321a45ef9c0d02cf4277980ac34dcfc7b422b34381e7cb11512819401b01bf029d10aa0fb8a35906ce850ba38d9f43605917ccc9b0b5d4a",
   "lightningcss-win32-arm64-msvc@npm:1.33.0": "5e4b58d7a41fe3c37ce2af7b1a95c3722a6064a84fb6286ba2cf1106651223403b5a5863ecd3eb8fb9732480e612e30d786b859329391b0197dffc88ca18c953",
   "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4",
-  "sass-embedded-all-unknown@npm:1.100.0": "ed802ec849fb09307294e942382bd19d72c79f53dd348db51fd431f18354876f50e47bef586a27fa1546fe68c1df638e05d9eace5925074b3e117419f1bd486f",
-  "sass-embedded-android-arm64@npm:1.100.0": "0a219201304c6e3b37e7099092730e978e1e77bb5ab1b0ecb84d72bb4f78b4703552d7f2937ba29250fa67032a23b0417e47ddbe497ce3abd8386d492fbcbdfb",
-  "sass-embedded-android-arm@npm:1.100.0": "460f04093b37d7bb0a2b6b689622e084795a0c0b820327ce57b7905e6495de777d669b6ac663bf728fb9f62c99e1ad3a6dfe7cc15aca5005037a217130aeac95",
-  "sass-embedded-android-riscv64@npm:1.100.0": "5b84b0b8a00197571f7d82977af81c0d88053cda91cc1c283f80821a4d8e45532fc8bc974b2c53a3ff869f49f60b2c8f412c90694fb9fa1e5f7396fb3ca7dc8a",
-  "sass-embedded-android-x64@npm:1.100.0": "d225b29000a7ff1e0aa2a64e5d60ee63679630eaf717311b20e972326ac31711928c2deb2f78d6a5ad2d3b9ef0bfa918d40940dea01e75232db7146624e66323",
-  "sass-embedded-darwin-arm64@npm:1.100.0": "ae3b9b1ef84b5cc53f2c364295070b8ef8fe7c8cbde6ea278d34d3fa0e1636168f13abe074155549587300c1c91d90d07b2fba25f1f765f62aa26729a0f2d37c",
-  "sass-embedded-darwin-x64@npm:1.100.0": "85b6aecb66dfe00a3600eac244b1611c04e608f42fc64720519d0996a5a59692b619176ea726647aa031b496c6a147b3f1b2dc8aef43c61c9cecec63bfe1d138",
-  "sass-embedded-linux-arm64@npm:1.100.0": "9ea709b02c24242bcbae8cc299913b1b28ea85c95c3a4a14b645b59f7cebe283c199b2e823edf8cb76255216c160c5642b0ff02d63cd9649ed2fc67aec900adf",
-  "sass-embedded-linux-arm@npm:1.100.0": "1f673e52323446f60d069182dc3488e957df3b7e4b17a6973c39bd1922d073521e665371a64d76f527287a0b1c3e47825b4252c51de0817d02c069c4b3839252",
-  "sass-embedded-linux-musl-arm64@npm:1.100.0": "f87777a45b855531b990c2969b2a7c8dae02b5a3e80e712e093b61632384db5c176cb776507f886791cc378b504e936da30e4bf97d105454ee7d520f662c25d9",
-  "sass-embedded-linux-musl-arm@npm:1.100.0": "66887ed9ce2f552942a463f2276c4d93dc2ef6ad55797507e667580f8b1911c5b471a941c3a1a999516fd4802cc833a4f39a738d2e65bb2a2d76172bc56f280b",
-  "sass-embedded-linux-musl-riscv64@npm:1.100.0": "ceb308bd10e2176e6885303e8f64a414eec5d6db4badf1517069c744fedc4fd05f0d34abae2f71dfa9db4b73b2269e7f1d793a600ff4610f165abda35b06c4a2",
-  "sass-embedded-linux-musl-x64@npm:1.100.0": "64b02ea419edea470f485b87631f065b891adca5cb555b3089c6922200dc2cd6982ff51dcdf2bd44cb7aa3b6e81590346f672f1f64481609734176536cce6e47",
-  "sass-embedded-linux-riscv64@npm:1.100.0": "9f443b08cf057d1577b5178608b2fa34963a614e9fe06b132d77065650536f1013dc567f8754e3d059f036e39a4f58013c512cb94bd7497ca839f5d5febce25d",
-  "sass-embedded-linux-x64@npm:1.100.0": "85307c181232f792bf6b7ed3c4849d043802d4b0a2988cf589efcbf83e4c49099f0a599084d08dea160723ff21a931c5f4cb4eded7d300765c77dd13efd7f1ea",
-  "sass-embedded-unknown-all@npm:1.100.0": "576eea8f7e866bc5aee12995e219f65c2ddc9da3c848950740c2568e1dd4433a782be6a8b6a87e1c9fb27a03e6e06982efa3da04df8a2dec8cdb685f72f56a63",
-  "sass-embedded-win32-arm64@npm:1.100.0": "bfd7231a5965a4f9c31cf9778c664a6917ead537742beeacb7042c4e7f40301cc305c409620643bfa255a31efec69bad637ae359e8573376891b41ba9f4eb450",
-  "sass-embedded-win32-x64@npm:1.100.0": "d78da6f82e616e5ecfc8221648029343320ac2cff8357152ecb582ab5ac5dbd20a838cce78d29a8c9986310e2a097c263dbab93c105affc5c009c71fdb1de5fc"
+  "sass-embedded-all-unknown@npm:1.106.1": "b9ce301a59ceeb4790179753d64769e84715dbd2727c6a515170a7e63574addd439a1bd9912002816fca40d515423284541ae6a7c62b1f0e8430586129440a02",
+  "sass-embedded-android-arm64@npm:1.106.1": "41f98585e8f176a6f3d3200698f584c8d06e9f291573c009c6bc78f5688f3a30e498b4a81735c56bc0e1448bf9beb87c9216dba9db05c45e653e216a03242005",
+  "sass-embedded-android-arm@npm:1.106.1": "04f884e930fb399e220c575180198bd8c283d5691b82b39708ab75134ce8b0889798ad39b998a9206ce46b8103415d260283c365ef5ab2eccbfa9bb76e1b4671",
+  "sass-embedded-android-riscv64@npm:1.106.1": "d4b7a68fa218720fbe59c83fc8028f3313fb2e9042e9f359185b80595cbf7c685a70e73d8db005aea4dd6ef62beb49a66e02dcd39fddfc851685eb19b2e05016",
+  "sass-embedded-android-x64@npm:1.106.1": "7c82e97f5225944ed31f87a8b53506efe55711aff7287c83b6823c5a140a74436f0defed0d5376c43db57fa887bffc7cd3f2f52d9f457657d68d552d4657341d",
+  "sass-embedded-darwin-arm64@npm:1.106.1": "11f11f70753a4f1800be2fc05b731765efd2758e17ca16aefe8cb0a419bfc151fde656d7e730751b0044cb565dea7233e3369a7825ebb26b4decb6204c4d482b",
+  "sass-embedded-darwin-x64@npm:1.106.1": "85429699f4bef5a1260410b993b6854a8bb076c105b03d4e338ff7be40d852375babf0728ab988ae216943713b77de726bd20d751017982ae09fca77f049b253",
+  "sass-embedded-linux-arm64@npm:1.106.1": "9d46d820846cb12aab741ce8cf0f68963b2395075ee4702bce8cbc0dba80540edaa5df827570d459b8e3c68557fc3e3921289df648c6c180767ed6d154a99bde",
+  "sass-embedded-linux-arm@npm:1.106.1": "8ced8f7f370c0ee3f1d3fd7f57dce9840baa0c8f1bc8dfb5cc4a2316a3b66f41d1f02fb2dae18f5ffa6d51ed01968aba7b4494c2e0725a4e02dbcff4ddda5382",
+  "sass-embedded-linux-musl-arm64@npm:1.106.1": "7803395188ed5be157ff85a3724ae5d4116b324ff52efed88a6a6a60ec43d9f455f1553a0a9746add071c1a728212e6dd2714a5d4989fa46ca8913965ea045be",
+  "sass-embedded-linux-musl-arm@npm:1.106.1": "f4b83b522ca1469189faa92b5ecbfe230545a945cb445103a8f14f8dd436385976713360868f3d7b4ac56f1c576c558f590bfd708c10f0e9b3f76ba3e74382d7",
+  "sass-embedded-linux-musl-riscv64@npm:1.106.1": "56356d7855e11373a8ad18a998668a80fc24090b8e7b050b3da02cc4aaba12f3f476f09c6eb75371f458d13d279fc95209cb525d17e9ecd78f10604497ddcd98",
+  "sass-embedded-linux-musl-x64@npm:1.106.1": "b86db5cdb70438063caa4f91bef57ee1a740b7cad7ffb0ac470b6d3eda4d6588490b57609a51db855f6a210eaef17c4a6f3a7df257279f81a03a6315a3a2faba",
+  "sass-embedded-linux-riscv64@npm:1.106.1": "64544679a0180936bd7c03d343d4d98ff55e8a726c5bea85bdfe701bc78b85e8f1eea5814571394753cb0c5ddc19050e1a4e58e836f2fd15555e80c7ec28e962",
+  "sass-embedded-linux-x64@npm:1.106.1": "9aaf7bd8be48af8d42104b990d10d5ea06366471a38d447023d3e53dc82fcaca0d6c86bbbcd0c0884dd26aecae583b1bb8c8b1db55fa0222553fced528b18038",
+  "sass-embedded-unknown-all@npm:1.106.1": "7d8a566cd8fae5bdab9f870f2e25ca9b1cdb33b68cd8104afb747ac170c4d7fdf3ff9cdae4b94028b93f1b0335aeddfb253fd7f1f7500dbf214f54fca43c00d7",
+  "sass-embedded-win32-arm64@npm:1.106.1": "e03d7d12cdc5518b614fee01d94698c9bcdf8e5c970a46ac759a5ef21df889e1525ffc8bf515db5c7c048faf1ac5c76829786c992afa5d6c1b09b5579032831e",
+  "sass-embedded-win32-x64@npm:1.106.1": "2f21c3139306c4430a015551d7629dfa5a94086c5afbc529b720b6182138da8a860dfe6a629c96876317ab0dea6193da3e5481ad3c378d124164f70d50b6b548"
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
index 631f04ec5b15..9523a35f0b9a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "advanced-camera-card";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "dermotduffy";
     repo = "advanced-camera-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3zrcxnTfBoqe+njExg41MlrQigamyVkxM+5RqgjilPY=";
+    hash = "sha256-VYpVT1FXqjc/kg6XJd+lFeyTbQMKT8jgJLOG8CUqBE8=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/dermotduffy/advanced-camera-card/blob/main/package.json#L201
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     name = "${finalAttrs.pname}-yarn-deps";
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-hlsc+iE7EZxJHA2XJka50+2DRGRv2IvQNg5BFk0uM3U=";
+    hash = "sha256-Zcuft4fSHq76E9iEPLaQqShQTc/7b9v7+WWqT1yjDcU=";
   };
 
   nativeBuildInputs = [
