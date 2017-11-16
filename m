From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-beta-bin: 57.0b14 -> 58.0b4
Date: Thu, 16 Nov 2017 02:41:29 +0000
Message-ID: <31727.patch.de5049c19320@nixpkgs.nixlore.dev>
In-Reply-To: <31727@nixpkgs.nixlore.dev>
References: <31727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31727/commits/de5049c19320c2de802f1878b0fbd5750d6feea4
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/beta_sources.nix     | 772 +++++++++---------
 1 file changed, 391 insertions(+), 381 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
index 16b59debdd42..c2b5a5370ae0 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
@@ -1,955 +1,965 @@
 {
-  version = "57.0b14";
+  version = "58.0b4";
   sources = [
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ach/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ach/firefox-58.0b4.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha512 = "07c3398805092ba5d252adcdb690a144f8143a8827e70e3be3cb71175735c9c37c9d0edb93936f8cd1af16ad7a6f988b8e8fe9eaed7e36bbb85abab0137893b6";
+      sha512 = "deedebb0337ce6cb996746025daacaad1aa1e969cfd3c444255a1dc166d558af87a293a73645975543c0a33943790fc033a459cad40b68711f1bfe632c8a272b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/af/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/af/firefox-58.0b4.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha512 = "fd954a1ddae090d6bd2c76922d4ec53ef249749c27996fbeb1276d2d82284540a000ad4fe6efbd690bb5e73b6923016d5c9c98d34ac5748c29791187417dd8c6";
+      sha512 = "141094f4ca979247fed85b545b4495cfa4838a42b199ed0c2a5550f9eb2dffbc5b070c9b7821a2b1d9f1b5adab41a1833ce08ee539ac9f6018c985a12c01d07a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/an/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/an/firefox-58.0b4.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha512 = "c57c10028a99df1694897966f54aa6f8b85a6b2d0ed23699542a7a2bbe458e26d622e2de398bf7559bc33e7e4172d23d5aff8402048174a39804247dd8516e0d";
+      sha512 = "7ac1162e9732c81542e0ad055d3cec3abc9bcc4d21a3c89ef6cd662ede7cbca108bfb95f87b401f6282af4dfc341a432c347017f65923e8d0694e0b8400cd246";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ar/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ar/firefox-58.0b4.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha512 = "a4417b95c1bec25f148c57c42895e84024153065536a303f8eef7a0d9a7d39d4de8bf287f3af815e8ccb7ec7ec797f098416f78775acc8d778c91975d6268014";
+      sha512 = "3f0f70b4d5906bc5518caa257b536ef8aec675f3c3c7f87529f5a72ca4f4476855a70f9461d7f28a53f77ae90d9bb76c99ca74af1b9ef008d2971c37a3a43f85";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/as/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/as/firefox-58.0b4.tar.bz2";
       locale = "as";
       arch = "linux-x86_64";
-      sha512 = "5b624b9d0a4ee345d5c7b79913a8cdb48acebae32f088479c0745acee925d58c826b5125186ffa7c017ff3524983bfa06fe5061ee9423c37fb6f0e7323cac85c";
+      sha512 = "5ab66fbec980310c97bbe9668fffca31e0b49fef73dd6bad9d9502a4eeb5bfc1abb20d7155a9c820d29ea9c048b228140ea7cd3458da049e8bf07cdb2fd0ad4e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ast/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ast/firefox-58.0b4.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha512 = "efb5ac3daa79a88425401f2bf5df6c0fba90fefd21840723cedc8ebae149816198b727dae67c3f74406c47e01dd2365d1eeb92c39a549f1acba4ba65dab704b4";
+      sha512 = "5674cc678d0d24df626a8c8fa267e904ab06bcd331afd6c7b55beacaa0ccee0452bc49441b4b66b86784627280d0c866877dc5de168866fd6f59f435d67db089";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/az/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/az/firefox-58.0b4.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha512 = "703332727a0db4a51a39859209ce76120cbdde5a00d32a931e118e478dbb5f4a4e8f3d06abfa9bc97bf66a411f533c23b7375599fc0a7f0c13c9d7f518cb8990";
+      sha512 = "b1be3cead0cf8e59d88954c81644ec914aa321ecb12455f7fe1ebf9a2cb40590a4370bd12bfb6dfaa0a7d64a3b2a05971c90a10524e180d31e7bfee292a1ec3c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/be/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/be/firefox-58.0b4.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha512 = "d8ad4ba538e2e3f86ad8564e2418cbd34f33d4e89233fa6638acf10a3e10eafc0b81d6c20b585b872c5c00bb6fa2af1ea4097c19de01446a6811e4843c99fbf2";
+      sha512 = "dc9593a30aa545381baa0cd22860e36081d1f2b2ed7a66bdf29b7afa03ca036e27bbd43f2998a7cfcaac5fd3db8d38f5b76eb5b73f8d776eaf48f2c0cbad8a5f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/bg/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/bg/firefox-58.0b4.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha512 = "cb6af38306ab8bcd9229cf1dbcfaaf310108c31e28dbae6b9fc21a4cbdd82baf9fa785a9a94bdacb779c8679721903bc721a0e7ca2a1a09995fa97f1486a8232";
+      sha512 = "24660a06be7c3ee113ce11420b3baf01cb9be79d9b48c73e1d96d09bfb2fc7cfc5393da863a90f3c09edf89efd25af5f6cc4f225b3045dc9d6ee997731b8ec6d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/bn-BD/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/bn-BD/firefox-58.0b4.tar.bz2";
       locale = "bn-BD";
       arch = "linux-x86_64";
-      sha512 = "1739ab1c4c1a7387dab56fb89762b26d8cf279c14a7bbfb1f7f888e9c2c714eaec84aba12f1384defc7974e207b506e206f980a8a68be7f274cccf7232f30e32";
+      sha512 = "6c57c6b253dec22ac4fcbba2f22ef4dfea73cb72df65000ecb735d9d3bdc0d3e2f30ff717e1b7244e298091c6b225d4a9965fb132ff952c2a8f62737067ae35e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/bn-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/bn-IN/firefox-58.0b4.tar.bz2";
       locale = "bn-IN";
       arch = "linux-x86_64";
-      sha512 = "358f8e3c1e9774fabd6bd8faff4cd2903c0e0cae6e5e6ee6f2ceb228ce7d489ed9112eb729a4f7d0ea25c377a2a54772279ea1343cec449b949688dfe19a69a0";
+      sha512 = "d1660a2b79ff402a29851bc3f5b8eab925b4dc3c0dbc8070d036f35d2fdc2ca4a165513825f00b725c4b0af710cedb3c68742970e274c1a6f0fdcd5b5a170ea9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/br/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/br/firefox-58.0b4.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha512 = "df0c34c951d81d500a0720c2a9cfda76831564dc45d2e34d37b677702414b2f53710fe4eb7f63257658fd058ffa648a904aaad4d864a325a1b1e1ddfee2faf32";
+      sha512 = "ab6cfb736887abf594256fade7c3bd9dee4d04efafaf5e4c91df2fdb1784f63fcbeadc16cd425332b310ca7d32f21045bd989cbefb07cb6c8a55351e2369da9e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/bs/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/bs/firefox-58.0b4.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha512 = "091cffc15f609bfab74061f13c526d4c13946e7b79d3a190ced0ffe2fb9aed457e1e1780d9c152699f4b42aa920d9bc77701eb944d9f9671b70da3278fabde8d";
+      sha512 = "31a4068c20dec5bc1ede6e2e30154ac0b27e1d334dfda268c3ce9c8b6b64c726c12c9af3a55a7cd1d5863d6170ce5fcf87b83a672192a78229eb0098893ab610";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ca/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ca/firefox-58.0b4.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha512 = "cd485d1202daeee2e24ca812350ce348ba93a0bf389741b13ad6aa6a81ae4c57007ea0b312e401fed8c268c8a86b5ccbf62ee25d2c1d8d787f16e92467f3c136";
+      sha512 = "8b8b60f2976445c98fbe0bd413877eb18356ddf2044e40df01dc5bf8549f73cb796864c282f4da1902b6426ce1b20dee005aedf56d45b87137439a240491c4e2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/cak/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/cak/firefox-58.0b4.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha512 = "c5573576cc70d776f3d40a2451295ad8a6230b0de280b0a2a3dae7ecc2c1fcc2eee5fd5e4df91a2b1c9a63411263a4a55f0bfa605a0688cbfb10c341dfe4eaa0";
+      sha512 = "593e2917057d6cf999b72c10d75bfb1b68c2c0f72a38163c065e6509eccc6c52735d329f0f61fa8bea42f1d5cba1fd307d83ca02c24d4dee03e5114f01d1ca1b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/cs/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/cs/firefox-58.0b4.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha512 = "771141fa3d846651448b158d8ad583a45dd2fc05ca5e3ff2ca19687431a140744707260b3ad9e304bb2062757ef333815f69e10a48e72308a802f9088e24b22b";
+      sha512 = "f65e9199f2a457901cd692373236ef98f7987b34bb23868b590d46ab0104ca40db60c1d12b182df36a2e56a59bb820f949855c006a80bdf965202725aee7fb36";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/cy/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/cy/firefox-58.0b4.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha512 = "7fd6f5eb9473b3ee68a7a2a98128c205df6654bab21e4c19f6ecc1e427dcdca3b93e9ff22239ebb652a545a3cb8892782e34cb876ada78d604bc48816960f897";
+      sha512 = "7c9dd6e2f19f4cf0b70489986ea9a578a0e8684647e012f94b552e3d9039271a4f887670198a9e7e8ad45f24df6b9d031313ea5fc84aac527e47e472046946b2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/da/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/da/firefox-58.0b4.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha512 = "30df907a7e99f41f9291d2e677e124363a8c2f702e90db870e2ccc1bbabec2266f0c64fa3daac66c5da1543056d1e3e1e8458dd4627cecfc0a9090ab0aee13ae";
+      sha512 = "2092f4c85a470acafa46e74de5943d058a6ce0ffad45a15bf01837b928a45bb5039f8023a08ecf8030be2b9b0836e6546f8f756b9f0cce5e1310aa9cc8b6a26c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/de/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/de/firefox-58.0b4.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha512 = "bce375636ad043e2a9e331ecf84154f5e329217b6c1697ddcf17301115f39c6f35b88083cbec132f92fc30d93b414a8a913ddf02ff0c406295047d5d11a7a3e1";
+      sha512 = "06d5514e45cbfba3a65e628cc39a53fa01868e90f3903611d03579e5ebf1d8f827d0f9c87816f08dac6b6a114d89aaaa7180f889841fb275df0043e2f2d78a72";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/dsb/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/dsb/firefox-58.0b4.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha512 = "0b75a555b9b02759b4315d3f77d78e71f2106db1b2901457b54e7a487b9f35a0aed3b6f47e7363257b2bbcd42104783fe14bc4171d658515b72fb61bdf9b0fd4";
+      sha512 = "682ad57cd28b4c3707b8639695d04c41f74779cb448553b9ca4511c8ba86f62c9aaf35889f345c3d4935c17f348a4b252b2244e8ba6463a5854b27da57d359dd";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/el/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/el/firefox-58.0b4.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha512 = "f4592a580dd7fa207943d071c92816c1f6583f579e8a8fb6564da6e95c0edff1c7dac24c581e25f874b354b55aabdb8fba17a2f4d9677b653e957a66360fabc0";
+      sha512 = "1b3ea1c279e32a2446337cb14a53cd4d0e4e82c949b4ba90bf50d3c6849e71a8580a64a781cba38972b2067b53f8e0f53880594cc63c145f8be05a14efa958ab";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/en-GB/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/en-GB/firefox-58.0b4.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha512 = "56731ee2e83a591201471bd6236a247a3a5713607344ae8a5c03efcad4f69eeec010dd89c1fdd6329325768a4b9a83ecbc278fc503a8d61244523748d0a8fd06";
+      sha512 = "abd26a8727d79a5fc4ab6178e516f2bc8a7f8040cc0aa477198936dde8280fe56ae16070cbeb7650cc6a7b15aac7674c99ad6d02b239f128abfbba38496b9245";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/en-US/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/en-US/firefox-58.0b4.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha512 = "cbe3a6ae2dc8d89ebd935d2c58d3f735ce08f45418c31f1faa9f75d75255a07fa87d9b7d53f571bfd876701b566e27cb8bd761cd167749e2019b1f3bc1fb569f";
+      sha512 = "00be7673a20d3f3b9fec086a84402c112566dc29c5b1399bdcccb80126a87611c93619587a168b112197da508745c85f9d044a2ac25cf248ad1c596e16c63130";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/en-ZA/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/en-ZA/firefox-58.0b4.tar.bz2";
       locale = "en-ZA";
       arch = "linux-x86_64";
-      sha512 = "f5c32cbea6753f4325c7cfdc99bacc4565b58b0ffb7cdc8db6d559922b8402493b502e7a05fda4e08746d48dfa50ca7b70ac27e152ceed3fadb9d2af2ac0f639";
+      sha512 = "45c32ef1cd907e124d1129bb5256ad923086d99835c38772c2f0d64ea7428b645f52994849f6d21e445b4aaf68837d545341c332e1144cf037c33bf17a16dfc1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/eo/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/eo/firefox-58.0b4.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha512 = "89d278965fb4c7899abdf17f2fd1dbde201c959b623c46ba4db51628a3a09c5e054a614b8657f7f190ca5e9cdecced24f126978425bb38d14c84770958466bb0";
+      sha512 = "a22cdb130eb610b69d00a4ab0e27c9319df4d2ad7156fbd38e697485e497539d3d87b6a2c624d97e635f085cdbc48777938f4e5872eba33ac5d552e6969d7efd";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/es-AR/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/es-AR/firefox-58.0b4.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha512 = "d21ed37e2d6461f31519d08040b271e9a6d476e7132f5db406fa3eb3fdce67384af376a89d740426fba12a5602c20a4d315c0e337f0707ed7b91d739b648ad63";
+      sha512 = "a8622e52bada74a106bdce9dab005ce28af38e0922ecbf35c54838d0c855a5dbeff10000dc97385298495466fc4c0602647d2610fc349328622bc5465227950a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/es-CL/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/es-CL/firefox-58.0b4.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha512 = "bd0dd077e732c996de27e5fabd22933aa1c1ff448425bc757be909ccfdf7a8a2f32944721a248e4998bf9d455fcce13c22a89dbb780c3a61d8fb06745075b122";
+      sha512 = "ee7ecbf78ec85eac46a58fa7a49c1f358c1550c2c1b64fb5f70a84a78bc3e577da6a80a23e19f1319e4a69af610aafbb8001fe4858e0972aba1d7acd18238581";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/es-ES/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/es-ES/firefox-58.0b4.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha512 = "7abe774d7c2baa9e055c382fbe4612244e9ce5c778185e86c1b4e8422ab8af4f99a949bc8560109e6995d8101f8563e6251643a5c6e4ff1ca9675b064e1da580";
+      sha512 = "b611cc7a4c73b60214fb4740b4bd0db38dc77be8a42b24c11e42ec4e5091bd75bd9fcf395358028c33cb287961d59ac0333817a087486d8caea0544c1aad6141";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/es-MX/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/es-MX/firefox-58.0b4.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha512 = "4f4c6a5cb3fb25a030a44f3b7c60d6a1af77b083ca4cd04711ed4663e276f03ac92f4b8be697554af7a4721641fc7588b005e27f2ed2c5c1efb947a64cfae8a1";
+      sha512 = "d011597e002a8c3ca511f96b7047e256c8aac7a80c0863238d3c3d380b1f6f911b8a902428c9800a59a297c13919fafa0be2c3dc6083349af97038ebfe73e97b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/et/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/et/firefox-58.0b4.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha512 = "f23d6cdaac6a412c28c633fcd304833bb341c159090575b8f8cd7bed6068a3ca3497cae072d831b1ac40ebc98853fec978a09009d3eaa5c1f6aa6bd4f8c3b956";
+      sha512 = "4792a5d23303ac7939cb166a8f31b2fbea5aedb2166d6b8d71ec0a9706bc84ed78a6fe230f54e5ff29267bebdb0e7a109d6c0825bc406565e4c39588a0acbf79";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/eu/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/eu/firefox-58.0b4.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha512 = "1f7f209e1faafd254e607c7bfceb5b1913c59361d55bfde394d2af4f745e0be54b7d119cf71a88c577dc76f0ca9a96fa52cdb38b27ed5dd6d270eef5efca2501";
+      sha512 = "f1ce41e1885a273da6a3699bde11684a0d0a1873a5d3dbc7e8aee57031d5f5e286f39a98d075f8d7c614440b57e3cc9998b6cf5dfedfb9aed039c1b585c4f2ef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/fa/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/fa/firefox-58.0b4.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha512 = "e175dfa91bda0daac8854d999cf3770332d61dc11ba338ba8a9c42718e7d470e07dab656a3a13ff25f4295df648196549b4a3f4b273061c278f03e0a76815213";
+      sha512 = "90b8586bbf906e34122e8af9ee294860d83988957e407ad8425fc5d9626392c16c2b0dc5f5f853eeb0ca62be5fc42bc1574c48d89aae49f47bff8f0692436e84";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ff/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ff/firefox-58.0b4.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha512 = "243c09586248988625ae347ad10b691cb5f93ad78562c3223a244403a5ad41b138289a992edfce91a8744f45ff8a2feb008ef3dfeca608fa2cf44e39746bf794";
+      sha512 = "a49f20b4c84822ec7478148a3899b27b4d55a8cf27972a8f913335ff5d91dc810e4ac11a2a308e85bd716d013eafe93c32c25abec8a794d666af9ed285943b38";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/fi/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/fi/firefox-58.0b4.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha512 = "66ac96ceef9d36ab4c16a288da714c9bb9dd72b12cd814dcdb3740135ce6d19f18ee564c31050b619a1af207d086674ea4f60ee01de3a18eb854f35af5d3fb8c";
+      sha512 = "9f60e0537fa2607005a0790ea6ae74bd39aec7a14804d10205b0ef3cb34616207eb7508e437efc5a8cf13d9ab46e17616ea7760fb4e212f526d49779d60b84a3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/fr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/fr/firefox-58.0b4.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha512 = "7a9398f8753c0b3d6777a5dab4c28fbacc493883e5326fcac0cb0a0f62509169768355a5c5db377afa6a1ec79676b8de53ccabc49666ac9830d588ad2c8bd8eb";
+      sha512 = "63a4e456d21bac73983da3d328d540b9aaf203dab78d166426b7844540308f911116483318b53a3fb962549c9fa4db4300f38c37fac20021a4783ce62b32bb19";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/fy-NL/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/fy-NL/firefox-58.0b4.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha512 = "b309d91af97a94246c9450eea61f81cd8f6e8564bd089caab7e1238df4855aea54568ae8d40c3c59e09729779623f1f488e2b18f05094ad79d7d773a82196eee";
+      sha512 = "0b871c1498c991d0c06f7e1d783d772f57e0307b9c9caa1f772c4068f226dad521ab320a4a5582fd08740e623190b97068224c7226055ece0cb1881de0f74ab1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ga-IE/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ga-IE/firefox-58.0b4.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha512 = "f3b699c8cddca58a8610aade833b470e006a804606ecf13f166239f32ec7fdf0ae57e6f91d3a104efd08fa9cb34c7d78026753d0cc235cabad8aed8ae85ccb22";
+      sha512 = "56091e8e478699d6114702e8525df0e5342d88843b77d0bbb645af823a790455f851060176cbeaf0323f9102588a7555ab1d7be6d8f974256a373a2398a5e0ae";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/gd/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/gd/firefox-58.0b4.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha512 = "261b14e52513485a14d4c92f580a9deb228dd730f77911dde25785b8eb7974a1fc6d39b6d377a3dabf3f488f9d29892aed86c38a115aa4c9660b27a229a512f7";
+      sha512 = "65a392e6679c6555dabedeba2370d51ed5ab0609f6a09bf81c1e598653a89f8a36e74896421e93ea4c6112d4217c69b1ed4549da510c4fa33001ff0682fbd526";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/gl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/gl/firefox-58.0b4.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha512 = "6028afc50364a4bc0e21fcf82181b3d6ab44a985d7ed55fc090544d25c0bd65ba8737e1b653e9cf860f201c6c3aded33693c2ee7cb7229b899007e9a607a39fd";
+      sha512 = "0ecf89189d527544c82eaf185ab8b261e0a39c48594a63bd362192d0d07e8d61767783752cc8e543cf2f9a0a1a812091cea850bf28d59e1c363ed1fa82d233f2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/gn/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/gn/firefox-58.0b4.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha512 = "a189db0e527b1a69d1f42b23b5898224313f73b269ece12bcafdaa9204cecc2424660ff3543098cd6036ca17c724436fc6cce9fa7f38376dbd35c943f56cb559";
+      sha512 = "4f8476997c3ec36859fa187c3e039301e6df3180feb729727e24d0c18d4faf5ac78890b2ce11abbd6821066a112814f3b4e038f41c069c811b5acae55799b71e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/gu-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/gu-IN/firefox-58.0b4.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha512 = "59c9e99ce0da07aefa433b76a961cf8b9294b30c4c3198ac7c8cee5d430c89a10058f614f0955ef768d1e0c12e583fb98612caad4cd48389454b9878bbb08667";
+      sha512 = "7cf6d50640aeacc3af71859646c87cc59697cf02398cdd24d6ea34c6635c8bd2c8506d7e8d7b16dcd70f90a30f8a05248930f943e2e11b07531f476f5a6af72e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/he/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/he/firefox-58.0b4.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha512 = "101f7135364f544517674f8c0bae2d16aa600798ec7755f4e02d0827df6920a60c19fb0d2ab3dc20febe1e9dfecd192a64fddfb2697b825ac940de530383ad7c";
+      sha512 = "daf0afb02314802bf5670c9c460b7aa26118569dee29f907b76e88e167cb0be4bcb65f3c6a24748b0c0c80039b137ea23535ed255fe41ce75ed1d6b251897140";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/hi-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/hi-IN/firefox-58.0b4.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha512 = "dfabec31fc6170e3390a313a6f201ee51930c1e1c884a5e1b0b2107a2a3c1d19753c91404146dbbad9dc572f9828e3196e6fc1002a9b318b3648b1dffe2a9cf8";
+      sha512 = "e75da09707773dc3932da3a729bb34bfd9f61fa7e58187a5a71ba81c18965c192dac5b682f5789745d625d6a23b209e954b9646f33e1e39f6b161432295cd4c6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/hr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/hr/firefox-58.0b4.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha512 = "2dec6c07adeda8008e3d85b6552f29f882b1bb9b89a5e03422126067ebf9eda03e0272f31464c42f8b9deaea174c26b1571c1c416f1fab63a7e67cc0bfc2c136";
+      sha512 = "35ef596c0eca3603966a12c4079c069e24deeb1504380efc5b302b998c78bb273e9a6a347c6957abb57d2c71c1cecab7889eea9e2b0eed0ca5e67c01cd5b691d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/hsb/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/hsb/firefox-58.0b4.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha512 = "b5dce6117e1c964a612708263adc5533d8a063ad6586030fda1a214c6df887995f7ae7782039f063786bb332732857781392c16c646c29d9ffc53fc3c8cac8fe";
+      sha512 = "1a541afb8f21e52182f31041723a0bfd900617af8272a256de03cbc10eadf9a30054007e3edf9ad3e4ce99dd9447922b660f077a186efce55b0ebbaad135a9de";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/hu/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/hu/firefox-58.0b4.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha512 = "fe5654e089d50c099aa3cc9279c0a4a3e975a3e10d15b9b832249d082f95d461cbaa51f5851c3f4a680419e293fc9137b1ddf275ad376e073090db37ed92d888";
+      sha512 = "073e6c82483c84d4b7f084ee84ccddfb435c2212e7815ab65665ecb1fae7b7f0f29caa993b1bfcc91f69e09799763083d2c042155b1f0069ffc80377df39b97f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/hy-AM/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/hy-AM/firefox-58.0b4.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha512 = "9678679c8bdd32131fb7397a88098028a955624a68d59746d073671298a3ecbd8d2933675ba564fed0650f44add7fc1135f441a3edf2ea932cfe6fe5b2ef5d13";
+      sha512 = "8529bd6ffb6e3676f138ee5b62ccb0958b362c14230889c43b3f458bc23702c22fad5392069e4ea29d44296d396d885ba22890999b9000189a8138264b01f6ac";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/id/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/id/firefox-58.0b4.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha512 = "c863c503ecbd71f17c311f99d94a86af12a57bc1ce0beed6fd0d0ccc5c814c25e5636de9127610b768fb947a0ee48ea585e1a205e1646ab20d2f6c2044b67618";
+      sha512 = "4f85ab6639c0422edfe61839e7a815159f8bc69cdf7d3e516274890f1c11d99684bddf728d0bbe1a769ff1982a88b123886e68c4da16b000425a0f739304dfaa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/is/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/is/firefox-58.0b4.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha512 = "7fe2398dfc0da2bd215867414d765729e2b30620930ee1f50b98a348f6e6fc098c952d0c5ee200dbb51a84ec82f4ee2fe8b01c4a6fc879d2ebebd95f39f825ba";
+      sha512 = "ea187b3c1b2dfc1643a51d5f54f7161037d237ba29b8fb17128d75692b17af65f61be9ab95bf5bf9f93a5706a5b623100af08da64a5641e68ba7ded9bb7647d7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/it/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/it/firefox-58.0b4.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha512 = "043b409173d097ce49eda0e16144b3f50ba7f7a83ed679f8fd09c26d18914681e15b68308ec6c65aa09f26afd195b6f8e5afb4e2276a5717b716280450dc403b";
+      sha512 = "a88930c0435dc023d80e9f675e3af8262e8aee4c33a018caf88622d72238dcca98b4787025f3e60a0f8656af1f40a3c4e87999dd0f5bf1aaa5e212bf37783098";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ja/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ja/firefox-58.0b4.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha512 = "9c4391e27831ae034624f22e8643922324b7940f2b6c739d1c6b5c47449b83f2c8756b11efca47a42820a867248efc023876e1218327f1c8e80cda0c960734a5";
+      sha512 = "41423d51e1fb0de41c11f01f34b39c684ab814c0fbd9061351997fb61c6db01e62f03b45f39d9a56cb11c179afc67b331d636f6f1bfd4e725e552940acd04bb2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ka/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ka/firefox-58.0b4.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha512 = "490c43518d3cf1320d9a3e8f28c70908b31a5f9ed01b211f4e53aef67baa279eaf129f06ec6c21efe2fd4a89364f55ccda95847f058cb2f83fd1f92c466263dd";
+      sha512 = "6b9a3d7d8bb672e8e82c5c66d4d5b4b82e340f679d4cad2fe4bb616ff17bb7b31a380dacf3d5b78da89db593b92bdbb2b5d802126a01dd44fe602ebd707db3ab";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/kab/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/kab/firefox-58.0b4.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha512 = "bffa144bd5c6c0d3fcf9c8d44c679f22af1127734ac8934a5cad4d5e6726978133cc99c61dde870143fcfa0b07c146c4d7a84117178e01083a0c37d9b4810184";
+      sha512 = "0aa4862fb2ee3fc3c5319f1a1a1da89185372feb61c750a387920b5f20890cf9a88301019e886d420533b361d57e10fd2a04e7b915352050dbd55293ff7e3b7e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/kk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/kk/firefox-58.0b4.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha512 = "5b49760338013954ffcc3ae2c9c79b0d9ebd92f1a148188249559723bf23338a7b606b26f5326b48e2acb15e7ce023f4dd2a536c0cbf5b7af8eacfc33f3be670";
+      sha512 = "ecb88ce447a73be9fc9b8b68d9aac0dedfe062377e936104eb6ac450fe09eaae9f7eaec5c1d648e653bbb63f9f7b909933df965459ddd08031cc08710ecfcd5e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/km/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/km/firefox-58.0b4.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha512 = "7ea92ede74eda15d9a77b6b22a02a634364b60bff135da5356991644f474a47c16283670d24f2cc28d112c97f3b49fcfacb1c618f9caa16fb013c3c650b50feb";
+      sha512 = "91f236c24bf8ad53a2731890b521b6f9ed52fa7fd421096f34a14e7b8f43541993397224da5e9c1d8adff04daf24b54a8a1049a8888d4dfef2e4cbc68ae43602";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/kn/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/kn/firefox-58.0b4.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha512 = "e3d3ad10a374421603068c420e2c5c28ee8a9f9b822df556a1237eccc54a778ca572e09795aa9022cfa373652cf2913c621c2fab82484f7eba77f56305ed6aab";
+      sha512 = "ee66501f9b116f8dd3114fc5d675dca6fbb27f9074311603672fc5dc9e83c80cc2f31cd3b21c4e8c2067ace182fbcbda132cd86b40b1e5e72b6a69aa5c621c38";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ko/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ko/firefox-58.0b4.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha512 = "a681d5e49952f1e671e0c86854102979e052b84140002b968f791f4a325858985751a3872446ae2495802ea0c1df884291c8559a573cdb236cadb7cd706ce718";
+      sha512 = "b369fce2ab3d42adbf2dc2413c70a69cf5595f0175d3e6e3abf1c2701c8c62f04768a843c5b0a1864428dff79553386b4a0f79e9ac353e1ef9deba657f90f3b3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/lij/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/lij/firefox-58.0b4.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha512 = "b33522bc78b07958a3b5b80bc0833673b1516652de2a165f5bc7ef54575a21af20a922e207be02c4531f64503e97279dca4ad4833d2eb86a6c04f3fd1fdae7f7";
+      sha512 = "e0d6634e8f1021bf07312901117184d437656e34e9d872b84cb4aa2422727565e1f26639eefefeeec2ca83f13ac37f0fead33e9f380408ad81b45810ad5b80b8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/lt/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/lt/firefox-58.0b4.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha512 = "ec27a8aabc0736b410509a9fb9706627e06316b34a241639ae27108ba3c4945b4ae675fd85da390ae053603a0a13a124c0638c11c0750c665c8226446435bfec";
+      sha512 = "49f3c2380dde734346fc99509adc1199d1c55869a887093302ed31cbc8d8a8ca9f9f56a9fec7ea2139aedf162b7c1be462d55f6b765546f18adf64293fe64747";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/lv/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/lv/firefox-58.0b4.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha512 = "bc4b125320ba7033946a290e0d974cd4a4f517ae9c9e2a24d86d28307476fbcb4372ec0cfc567d984e90d105cf692a08100bcec81e4ab615fff19ec0ced0096f";
+      sha512 = "79e238018a5edcbac0f708f8016416cf534d1fdbc4698316d8eb199cb6d763587840b5fe39c43037cda06a9734cc61788cc455cf64661d90e86a6ad7d5623075";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/mai/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/mai/firefox-58.0b4.tar.bz2";
       locale = "mai";
       arch = "linux-x86_64";
-      sha512 = "2aca4d6ce673fcb71a8c6228e243157e597573d152d05bebdf8b9df3bdb479dcce1708cdaf2462902c5ed0b7eac83a9dca523bc55a6bf6b2a9fd1d4582a3d68b";
+      sha512 = "5be76ade3bc73a101d538b3653417b41060dcaa2cd6f4860dc3fcb5b64bd4be569303ff7369563191b7524319aadf05b03564f40178d021d441320c8f2051ed9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/mk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/mk/firefox-58.0b4.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha512 = "22fd8e59aad75508702ea3fd37af4261f864a76e943cf6d07789d4f1d094d7e0d5e76e5d4c92b6dc642e0f30047d4515d8520bab667c05c16aa4ffb60f0fa168";
+      sha512 = "f8e1c4a77d63b7dc6a4b4023dce9b79aaad5c9fc54daf34b5dbf46a6e7868f048293dce081a15291a6a8127d8e2044ff2cf24d2796aad6c31eaa16b8b45e3cdf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ml/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ml/firefox-58.0b4.tar.bz2";
       locale = "ml";
       arch = "linux-x86_64";
-      sha512 = "f96568186cf49bde7ceaf36805277c0cf4d75da2d5930227e625e2abddd5b740df4207ce53abac24c77dc755f52132204b945fcd7706de4e3075505635eae9fe";
+      sha512 = "4faed0d90a7612569e9534ffc6da27b1c6e98bf62013fd50fa3690482417b2858a7ba1c4781efd86bc5fb31b74202748450f4b369f5807b672380bf38c4f1375";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/mr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/mr/firefox-58.0b4.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha512 = "82fbe7593e52299dbebe38fb97126b91f57e48968c7235d8adba93776ea6c6883dd8eb5df3345cae55d156a7bde2004f1f446339e46de90c85f1525eb1334147";
+      sha512 = "a480e85b50ee348dab802b46da02c4726f3bd0d40f8542587e43a38e2a2bdcea26789524fdd4df0b45a31a93783aa00d8ab3b8db23f57681c49e15bc0cf090c7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ms/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ms/firefox-58.0b4.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha512 = "3ece240f01f8322a86d1b8861be25e895fdbfc9a024406727400e0d6cee8efe88a11cbd6799e4b7d0d8396cad80a6a7438d4f0e3b641f94396a7d2e80be06e02";
+      sha512 = "e83759eb69f09325635b5c57fc82ba1ab32b10a98f4afaba96c35d3386d09a261b835a20de54267d64887b40d2b3659cc1ff16a29e3320baaa201dc160388764";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/my/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/my/firefox-58.0b4.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha512 = "9e670ecd9628c8822f634031dc7b6ea2610687df8967591ff44a3fc2922fc11bf84575811e9e0f51997764d67c357de5020619e3f637e31c3421e64b533930dc";
+      sha512 = "e3b66adc0e76b10082c8b0ea1fc52ef5e73e6035c45bf9caceaa41822bf4bc30b603304da941d6c9576d72ed6f6407f45666d2fa416984dea5b989338581aa2b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/nb-NO/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/nb-NO/firefox-58.0b4.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha512 = "298d7d24c92a5f56f00d7d615ffcaa1b483882f5845f3de4bc8be2811ec6b5808a2bb813ee9d9b8aaac84a6c6f7bc600b45b7c22480e6c4c111fbe815d46e70f";
+      sha512 = "7970c3b8b1e5d78b0415d03a3779816bab6df9b32be6675c3ed87bd5cf548c0c619a3ffe04bb23949f9953c4b9141f7e59ffba8a9708e70ea41162f8579df6f6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/nl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ne-NP/firefox-58.0b4.tar.bz2";
+      locale = "ne-NP";
+      arch = "linux-x86_64";
+      sha512 = "30a8e6de82676936dd412c1c4eff54e5ec514c714e21aaf7bef609315b2fb80ff1c3273cdc1871e264789ca889034a37bc38df565eedf082e04df98276a26e77";
+    }
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/nl/firefox-58.0b4.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha512 = "c59787d50bb14ecee498e9c454e3ab79571656160761e95a53b41ae8196093f6dec3f435d9a69f064b9c4aff0bef332e2d5334153d98c8984041e26c82ef04a6";
+      sha512 = "38441f3991e507a74e378c2d45fc0392effd950d5d5f69f832d078f78e4e9bdbc9f2e76e3ce333ad7937f30dbe29fd9de735deefe876f7973777e1de2be6b6a9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/nn-NO/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/nn-NO/firefox-58.0b4.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha512 = "c7c9965a5810bcaac0f1b0d08ab6a9d660a00e40368369998101c2cf043837459e6e65078906c0278564412655a76987f30b671bd90edb25820362c3a846b1eb";
+      sha512 = "5514705107001925789537bf870ed100660993672e1b00a9765173fc26207946ad90e503474ec7a96a9f6b84cb80d772231cdb97023c5601e88401a50b0d3425";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/or/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/or/firefox-58.0b4.tar.bz2";
       locale = "or";
       arch = "linux-x86_64";
-      sha512 = "bbdad4aa7743a1af3c31eb81003612d0729ceeea5a0303f129f24e352219007b55f40a931a0140fe1b1b4cff694572d1141779238881376e77f30a3f3675512f";
+      sha512 = "a2ade98516e09b77bf9779bfdac991790842c313aac24ed7a1bb5c373376f50772df63aef4eb89f5185b7a65e032e3fc7b2211d369976d1e8c70ba85ce049bdf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/pa-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/pa-IN/firefox-58.0b4.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha512 = "99f5ba6937e08c2cb0f05be9b8f2e87e1f27d5ad610540b3011cc2fcd11c2a7a84a1cdaea9b6133d1c9a38311eaa13221ba57bdb444c9aa343c446abc41c986b";
+      sha512 = "3bf20b9ea7228fc400595086e661d7f5e42d87089f235ff92f888dcd86f89270ee4c33226b5e3e6e5df17d04bed1c74ce8f21c192ab287b3650d05e3ffafced6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/pl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/pl/firefox-58.0b4.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha512 = "956648b1f331356f8ee31158758fa0ca7cc7685aa7b20c1833d87828f5f4d695fb3fdbebc55f4862c0f76afe72ea6035261c9ebaaec2561d728d61a4bf53ca9c";
+      sha512 = "759eb8dff7451e5fc210bf3506668d33391e63008f9a04e775a987de6b26b195b9e26046f8916ee3bf87b7bceb2882b95a8b6949fd18126f72d6ceabb8a8ab1f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/pt-BR/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/pt-BR/firefox-58.0b4.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha512 = "528a30c7ec5c7485d0a64b6787e0c14c66f832b2289884ff234799631f4e9c6d620c3312ca3d1872e28c80c7a192b8e0e4d0b9d88dbad610268e9d3fb37b3a05";
+      sha512 = "166a421edc282727f5e7bc7abb80695664f010d46c86f6e8ba0b57dbe63858a174af3b0e551eb4624dd1b8d40f9c4de3493e5720583ab75117ade94038b4f8b1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/pt-PT/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/pt-PT/firefox-58.0b4.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha512 = "c70eb4dd653d035fbcb7de8bcc78cc1855f7d6dde8296a825d733a26e9c44e38c8e77ad54c63f806f12b90c601508bd6376aa620a1e0948c0b265dde3c2443ce";
+      sha512 = "777ab5ff9a2654607cce33bfc07369e5a7aa4e7afc738131289ae8e91e2e8a98759ee71ee3346c2222c3abe9988816038540056cf2be580c23b5a99f4eadb52a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/rm/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/rm/firefox-58.0b4.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha512 = "c9b9f0e3ea90fe7e2d5c2907d82e7ea5abd5f30212f1fc5e726dfe72adbe3835107cc836e310ee4bcbbcb6ed6a08bc8bea06d3bda08d1fe7a08ae20b6a22bbdf";
+      sha512 = "761c2bbef58ea84a0eeb0c8adc26f9258e0738121577e90efd7317396d2f7d7cdf12dab15417bae3a0fee36b05ad89320130ff45061091cd749a374820426ed6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ro/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ro/firefox-58.0b4.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha512 = "6246be75562143b57f27de69e39f9c82c7aea3e60d515cbab0ed5e32228f5b33abd61cb2fa7f3c4e73c65a6dab5ed446a0eaaa94767e0196d5b337e6b5a410a6";
+      sha512 = "62af69f83b68c1af866848814234ba57f6e68704175d4f69601c8224196174b7a708657251913ec846c8fd87743d71ad8be3fddcf1db8fdb912ca35e82cc8ead";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ru/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ru/firefox-58.0b4.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha512 = "467a4adb72e27ea95d324f52007e18c3ea307b7ff158a4e58bba69859f5369fca8e7243329e2bacf590f35315402af10d8071c34886a7fdc3cfd6e0548653aba";
+      sha512 = "358403c6949aa10e0880fb36444f945f4c5ab7d0befcd1b4f289a45a2a56a39aeef5c9b8123b5cb916b10e80ee94fba4362f7a82c9797556148b39d28952caf0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/si/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/si/firefox-58.0b4.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha512 = "47b11ccc3bdc373f3591ee73b84edcb9afe915f1bdf5b7abe65eb2ea675da44316a4ee5087c0c4e69a90dc337d43e201ac15b98d04a0ad970f8017d737e4f738";
+      sha512 = "a4e22195b6a710ff17a2d9833afd794f6d9738b7ab8cc27060ca4d84ba3624f55661a9ccfadf21025c3ca18687e39f763bbc5634df98592d85adc86331763cf9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/sk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/sk/firefox-58.0b4.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha512 = "c7696394b76668733814f1b2cc1c41cbfd962d4d58e424c041fd419b3da2559b1f4057a8aee328e0698ec8b350e7909ce5da3770f287ba485dfbcbeb3d1de9ea";
+      sha512 = "8e3edd259875fb921bfa0531a76a981b9b8c4dc73376119ce85645af058e55815cc452d056c31b70713ad5580437ea4a709acd48c066a362ee063d6404ef988c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/sl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/sl/firefox-58.0b4.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha512 = "aea6c90fe73f9aa1340de0ba8207089deebdfea21d5fbd5d5c0ada6df26a4acb4349eee4a7ce09f9088439cf059fb7fcd6169cb1c34c83a33c909bdb3ed7af43";
+      sha512 = "13e3a14ec93301dbfa64d9f6893ddf5efa0db46abdae25b60dc23f05f06a53431e33a368bacc59bd59e06a2ef5a2ca65f98d42781a4f51049bc2e7b3075a4a6c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/son/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/son/firefox-58.0b4.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha512 = "6d3a9b05ea14ad1281c51d99757475b6642a5411b7b409f2acba695c3c0a5719f4feaecd0c56713899475501fad3413fe46f4a3efd482111aae2395df22b1e25";
+      sha512 = "44482484a931bccfb5b72b5cece8afc920f058336c6e5faafb22aa943852ad8db1aac6d066fbedacecdad3c9c73bd1f253dde2ad0941ec59e2f70c6b82ef223e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/sq/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/sq/firefox-58.0b4.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha512 = "9e7639f9fce27b4c3b3fa265e0662b31360313569f1fad798c89ad1eca1944827c3aae23c283f4e153d3f81a73d235b5fac56598cc02dfe2dcb38aca806203a7";
+      sha512 = "67209b9cacf57c934c143d1c25207b748e22ffba148d964423a4768ffd487bc1d5897f08793259fae163cb0439d1a33e74dfd0fca7227dc3e05992173bb4f62b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/sr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/sr/firefox-58.0b4.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha512 = "d84980d2b454f33a33fdd9b44ea7e2c41a73a351492fa7bd951a8e4ec288a7aa4d12ae362443a664abfb554693e8a8f5428843b28ed48429de3d32575f94ea74";
+      sha512 = "6d73809e03ab91f8e99d44308bee19c7e1b2a81215e9602e9e9f5f9ff47ea9be8159ad037623958fa43a05dc63ee9114a6fda1ae12047f9500337fd6323d843a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/sv-SE/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/sv-SE/firefox-58.0b4.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha512 = "b26deb242735a3fa662687efbb8a293e76561821540ad701091a8b7033c9c1047459fac955815790ed026e4f69a51d2b0396a21102a79623b72f5ef8cbbd06e4";
+      sha512 = "785e4868e12adff28bf415786d5fd561eedc37939b3d91fd1cf0c7a53775923def9f0490bd3fee248bd81224fdcb757d78c0f40e910584ad05c7ad9443662d12";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ta/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ta/firefox-58.0b4.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha512 = "1e98d86b9df418542dd15a204ed70732dc8111d8fdf34edbfee8217460e04467a822b66804e9876e28f15e9167ec5a6dc1551c4159c136006392feb7ca218009";
+      sha512 = "75955da7302e1dada84885f7fe29c5aab0877dd60bfa715cfda2b2377acdb1ee6676f7e794c3d1ab1227c97c927110476a9309fe3aea37e39797381ed6a6acc4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/te/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/te/firefox-58.0b4.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha512 = "d22b7c8b45d37631434007b196c63044a860912826cb301a218b0aebab5ae8283370924a703cebb16a98a589336e024b31ad580b6fb57ccf3ed53f238e361704";
+      sha512 = "03ac58807e18ad9426dab427e3f2ada3ff790d5b963b511f548d9a0621a7a7517ef1a8f72367ce6ef86a9b7c371ec333bf57e83a0d5b69f605365f54b6e501c8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/th/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/th/firefox-58.0b4.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha512 = "8a806b68e3e5d4ba884bb9f72bf07c2bcdcf33a8111236fe837a41738e997116d092ffe73e4028dd7429c4bb0f097270fec7a20ff3b5bb316fde0a90af92d22e";
+      sha512 = "cdd0a99db05c2259576cfd2aaeb5d276f4e8005c011167c1e078585a2e99a4ca62c38525ae1602113b438478b4fcc81721f1d7f7918369c234e591fedd150bae";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/tr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/tr/firefox-58.0b4.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha512 = "9b1e73d28f5f1fc352f830aa59612170b72dffd7ae060a8f2422ce14ec46f9e646fe625ce36dc4d380fb58ba0300c68a83f2d8aa8282100f6ff33a43ca79d807";
+      sha512 = "ebed8b3b23cf520ebed926703193b893c61cecb1d3e2eeb5ee9df3fbf2a5f179c6f2e1fda983ca8446504a34a21081d1bfa375281f201dbdd4a740c476723ab1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/uk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/uk/firefox-58.0b4.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha512 = "96d471b413e980ced87be210faccd8cb6b796c17b871cf785c34f10ebc04c4c76ce4756bec0dbe121b689bab2f777e54eef6ea43750e31c1c83524d0825d0fc7";
+      sha512 = "40f7391f2759dd2a51042e9bdd76021e23fb5f92ecadc23c9b9939083c51523afed0d30d9ff203370b2e7d1ffc54eadb4ae0ef1d84032e64acf79cd9ac425513";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/ur/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/ur/firefox-58.0b4.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha512 = "0724b881cd4aa040b249882d41cf55260d6aca1f4876c89a42f717f00cecf40b32fa60451685b7a182d2ebb11dd08af7e0327bb5c9fe94b2a6f03ba8c9b4d02c";
+      sha512 = "04de60fa35bc316088aa29a84d8b3263ffd35b326a7ca4d27c51965fe84a7c5badd01790c7868cbcb694b25f9dbde37f9f65438e6b80212ccde8a9b8098e87dc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/uz/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/uz/firefox-58.0b4.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha512 = "bedf1751786c828779fb719edfaec466a299ec706e40dda5f886bffe911d425b82e9f9a3cbf5a0deadff7ee77fd63c73f38ce3462aa7203316fc0569a4423927";
+      sha512 = "d3aeac8d1dcfa9e16a6362279dc402bf7f7ac3fe69435c85fb64f737f28a137532891a7763a4ac52371e478158653d758f1d0944eef57dc70b5457d939a41adb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/vi/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/vi/firefox-58.0b4.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha512 = "3ed1b4f71d75d0e863da048edf60ee3cbcc5239d4a8ebaf69fa6d3a8e8be20e556dc838155d7b99ab2776ffed60e578ce253c8e6f57491dc84ef3b68049cf929";
+      sha512 = "75a56c484d24341e58a913205bb05a200bbf307de3fee8fb48d41d73ff7bb574b7165a340042c0c79dd60d3c0f3487ba1b0c183223740f1c3fccd26faa728dbe";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/xh/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/xh/firefox-58.0b4.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha512 = "23db4e5df5432094b7f31a688b84d23304c7890d0ef99cd9c992d7a108a08199b6f6f94bf3574668b9b0a915ac49d2c0e8c6b0c37ecb145da3f5e2a5660d6d9f";
+      sha512 = "a9af7b1f32a9288948720332756bce1296e2b0cf65f45c3efcd387b215d08e383e3a80ec0ec0689712da83c47b800691fef667004d2caccb1ef03c67aa71add2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/zh-CN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/zh-CN/firefox-58.0b4.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha512 = "bf08e65cf257f789dee34891818f94368fe89bb500138ffc72855da7acc62cc08a4eec3f4d32a637f59fd0eaf072994ba4d5691da300d75738e3274e4db3ff45";
+      sha512 = "cb7caeca081abda2c97b89a6295db1033b6e12d659fac275955b5aca6699e855c860286a4410571bd764475dbf7534cfa955f24cb77641993bd4e75f0c278696";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-x86_64/zh-TW/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-x86_64/zh-TW/firefox-58.0b4.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha512 = "6b924c8ad6b86cf07b6b2f01a6138636391acc519c469b7c1dd96ee5c707e1b81c656fe87df31519413ad60e56e06da46c0f762b26249426428dafa0420a5b97";
+      sha512 = "df875f7c62a0c2401ae230f60ceb35e068cbf1d94e478de260dc9da3620596cb269948a29b8fdc51d058f387559436710f97f729429f5c957625c0214ad07393";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ach/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ach/firefox-58.0b4.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha512 = "56d847a9417a134af10f53ac5630f7b4a7108b177444327df97511494e2a28a279990ad37d48fe1fc482f34b45db66f1c8d458162f253faef3ea2e66e42e7166";
+      sha512 = "e6c2f9dac23d3e0f6ea88171fb99b75061061cf636ca27e0e4395872c73c1c98a29890ab4afdbf7527870807b9e2f2422fe777ff608528fab147ea17f3056d92";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/af/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/af/firefox-58.0b4.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha512 = "98d55bc29423eaa62b1c5f179887ac95e8aa228ded6e077cc645660a048ee3e42da7966adb9dad5f168477262638456bd9509aeaabfb2a754f0435b60e9b3a46";
+      sha512 = "333105af5425ae64ab372b33ff9e00b8178fb8ff4441f5722478095ad4130212af91e68b4dd46f60de1ad5c6323fbb876e70ffc08c171a9653752825419fc984";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/an/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/an/firefox-58.0b4.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha512 = "0478d738826d3d9b0898ab93e25527b4dae789652a65a7b16ec5796b8e48e575387fa3b7474d7092ad851e107c03f9c58d8dbe738277371f2e881c56c9f727f3";
+      sha512 = "2d845a6a666b97f8ed0933bec96702cb4f32d9e397268c946d7704bcbf8c40aef9fa6293e37f32140751b0d0cd63440c189be03579f02d7abb7e90ae8ab25baa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ar/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ar/firefox-58.0b4.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha512 = "4c884b86e8ef6b554d85151f1eb780edbee0bee6b60f2ae3b30ff9be74591c4f4df07e5834d0ca5cad456c574abac712a8e856e07892df652f7db510618d231a";
+      sha512 = "4bdab62d639c657741153909b3312315f4d43cc0e0adaccd6eabdff11f33567f270699ed274bf35ab88fe4c8c561a8ea4faee3ede4800a9e34912f747ae9506a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/as/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/as/firefox-58.0b4.tar.bz2";
       locale = "as";
       arch = "linux-i686";
-      sha512 = "a58c8f47fea197a5b9a397f8e58f73e381ffae3426c83872407481f079b62a585230d2f389245d5eca6308e8832fc95d8dbb7da97d25551faa44c20f6e032bfc";
+      sha512 = "a7b1497a07d85f215c52dfd70f3e330cfd2bd39d3f00ab831209b5fd9e84a7e89c9afcabe82346ce679ccdb5ad913278a577f6337061ddb1569e614b09734bf0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ast/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ast/firefox-58.0b4.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha512 = "fa4f10093602f03b759502d76ed1d7636ca2fb0f83174869e3cdaec3503fae625e6d49a07c011dfdf6964aca7e8ba81861677cb387ab8c638a5a671864451dd9";
+      sha512 = "ce3db02b53a96072af8d4fb7c5750819403bdb776d69abfb5ae4c92bff182646ed9882048233e805b150a9f34a71d52bcf526454dafc8a94a6b3206e3a7fb186";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/az/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/az/firefox-58.0b4.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha512 = "8560bb32c0c3aec695d86d1c0ab6491ba0c2dfd0a936e7cddfb8d3cd35890db31ea233afc74d19974fa693614bfe7728e69b8d1ee47a34331b07674b0b57f118";
+      sha512 = "2ea815c39ddf5a2bbb24ec54c7e5ced26b08d4a1f9be455fbb8b28d21a4c0306b478dd916b36edb70e8239ec60240b650333e0844789b7b296b7cb59dfc6c386";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/be/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/be/firefox-58.0b4.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha512 = "026e1ecbddc4972cbf1a2a930fa1488b4e649ca7c811ad243a3c068f8cd6b57e5a73d193a3feb4cb49f012dfe3b5af9002f30609cd1551abc1ccc5e89476440f";
+      sha512 = "b4bb801024d4e009f7e7a483cece80fc7d11cb0c63fcd4a084c4545f803ad78a8b6ba71c03f6ff669c78f181c9c4ca8233f5b04345c0d067c65526038632ae7e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/bg/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/bg/firefox-58.0b4.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha512 = "9d145f71f46e12f071e8e181f6511d20a6ca5f1f1950cb076ca25b929893da7546b950450f7fcb41021c4591238738f9b8797395a86c599a907f0df687cf0282";
+      sha512 = "e72a11be8a4cf7138c08f44e5ec145593c7fee98031b9fbd971cda0f3eab7d2aa191fd5fe0a500803162e951d492601fe4ee2522fc08bce2a3ba2be691a06e4b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/bn-BD/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/bn-BD/firefox-58.0b4.tar.bz2";
       locale = "bn-BD";
       arch = "linux-i686";
-      sha512 = "846001c844e9ee3d9305eb5be18438af65d5920363f19935a60b503d4a31c0fecf1d7e6fd286cb7ee4b7e26455496b1d27fbf6ccdf2d2a432ec2e2472ebc9c75";
+      sha512 = "19e5cbcb4c0e179c9f60e629a9044036c6f13809a346332e3f4e875ee583bf3147dc287bf17aa1c8167acada67bf6f34488f9bca56ac1da5b51b0c2ad1c744b0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/bn-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/bn-IN/firefox-58.0b4.tar.bz2";
       locale = "bn-IN";
       arch = "linux-i686";
-      sha512 = "712ae023c09681b1ee9f41240d12a1641df5c4fd7eeff15d157c379e5b5779c65b93719b238fb121fdb9e5ce10809b21125a6eae23a77e1806daa0b2b13e4372";
+      sha512 = "099b0b1c8507caea58a953e4b0eae0c8819b6e3ebb02388cfa0ca9b45c48d455d18c062ac622c500cf99437dacd37b6e45e48b5667170340011e09acb0ddb74e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/br/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/br/firefox-58.0b4.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha512 = "b99c48b8971dfdd0e642cf76cf890706402079122311b1b6af77d658b03acf87feb67918cb83e5435cbf0746e2c2a7c49bf7283969685d0b4bd616d4ec3066b4";
+      sha512 = "bef1f90b5da06a7fa66089b0e1539874ffd1a110a172a47164a67b7c673115bebee163b2696b096192df4afe9b52d4f9e6eaecc3fda7964bf162e11fd9f94935";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/bs/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/bs/firefox-58.0b4.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha512 = "2203e66bcf453f22848df010cade83d6982178c8ccc023e05ff8fa60aa3f7e583f9d8e33a313fb70a696e149773d567be8228084708ca8d01b3cabc431a7576d";
+      sha512 = "f66c3017ee0d0b4fafb5a665403754b77b34b939c8409312ebf2ae98b60cb9158eff1a254c438a2ff2dc39d5b877bf7a837e9c12fa5f1eeb634a1b6e095d71c3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ca/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ca/firefox-58.0b4.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha512 = "75ce6cb2bd7c1d79b4260dfc19237a1344fbefdff9775a7e557f9a31dd9fc6235f58ca8bb8430b80bf0f25c14be5dc2509e86b41b7ff7814e2fc1baa63f187a9";
+      sha512 = "110bb9794d29a41eac98366c41ad90dbd4abb541bff76104f7d92bc7c2e2cdff5bdd74fb6650c2bb4baafd4afe180ff4999aa47e52ddc1dd3df59cbe1b36881e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/cak/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/cak/firefox-58.0b4.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha512 = "b4f0a11030bad0cd177db357bc49b6f745cd429d3a8dd9bb09e99db1dffd32ce8c21a94c0b98b6db703fdbe16750b4574b3378dfd40a358bc0c7957fd2cbbe2a";
+      sha512 = "8105be869087d1602b7ec02e2369a4c41c958caee8f8c2b75da3f29359ba1397d46ac1d7b1cb9bb36bb46e4b5a3a8da1babf22f698886ebe3a42ab9f015c8d0b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/cs/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/cs/firefox-58.0b4.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha512 = "5ee1dbd826801dc5b029c8eadcfe8d040f000527a6ff7f2a40713a137c59a144456adbb35cb202d7883d831486a0ad56079d07f681ce294a5e97825b7effd69c";
+      sha512 = "130ed06626daeaa52fff892c86c3ed111d2141f56430f815ea16cffac172ac3831264e40de6df8bd8b76d17d91698aa17491cf591876a0facc4bf3f4810d5f3e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/cy/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/cy/firefox-58.0b4.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha512 = "7116bf1dbec5603d22546b1927a6038812c2abe1e9e7e1ae556919e62f04af422950efd808e28eb7f8b349a9d79bf01b9280d6a6aab94bda8c0f6e2a8968b841";
+      sha512 = "890c1fcc9900ca6b98f1e9dbe50054102591af87c272d366b85fb33aa3de9740f061f95fa619bfa3958c703091e84340f5ca3e8bf1c5d0ded290af915540d4b7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/da/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/da/firefox-58.0b4.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha512 = "538ddf539a6d9dd22bc2dbf9f712773c1d7896ce2a49632d4acc2e5716dda95dc9d10393bacdf2fb7d24342c8a93c39eee139f32edfb429b0bbf7053b7bb3240";
+      sha512 = "221adc8d101c832e17e4bfaf4e0ab3af9c08acb1b8e0154712eac9f024380d62156fecff4a6de149662a28826a61dc16b87998726ccee5b7d016594ea96d6a8b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/de/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/de/firefox-58.0b4.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha512 = "ff33af1ffb0549951baa32e423eac3828b15bbce18ee03cfcdffb57504fb0e592db2721f7008e84562e5c1ad297311a1b3d4fd5ab41e3d8346a2d1ca50e54c35";
+      sha512 = "971239b0e467daa90816b60458fbc511d7e16fdb300740f99f64f96ffa7af8429b306004dd452954def5d454c331791d185f31b1d81548cf69b7d778b8c7acee";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/dsb/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/dsb/firefox-58.0b4.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha512 = "6dce022b035bf9c5d76c45492e29617668e0000f5f3981e3f132ca1595bb54b504cffa92d220e118fbefe8088f3749f4d077c591a12657ce9266b88aab8019c1";
+      sha512 = "111f9f1c3107bd1dd489c2a5dc4667418edcdceed8b74228740db7bdde83cae61ae365ae8ab62e2b33bcaae6fca7088ba3f9029e93d126df287e2da82279ca4a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/el/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/el/firefox-58.0b4.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha512 = "b917927c48189bd26289fabe3a51f59965c8a421aa941732a50aa9aa3769ce085ee69bb04202c21699f5ebd6ec2cff75ea2446246d89916127be9418bb00f47b";
+      sha512 = "25c5fd00b9532baadc29fd05ff0dea29794378ed39a42382cbb28742f450d55a0720859469c806d302a216e9e2953a16b5b8d7cec034e56b0680886ec2fd13ad";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/en-GB/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/en-GB/firefox-58.0b4.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha512 = "17257657f8366c5efab1a0c47aeb6129e624c883222a6bc3bbb097bb49b531894cdbfd39898d0d83981a1609fd3ea5dd101419819a1f156668fd3cdb3758b8d9";
+      sha512 = "70ffbea45212fd3dee86f9e00d601690635751b83d5c76f7996d0f3afe77767103d23d6f9b52d4ca16fa0662cffeb08ed819e97958458508444bf47d6b5cc354";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/en-US/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/en-US/firefox-58.0b4.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha512 = "c86cce7893fbaaf4d3b00b961b07a2f2d680ec07451b735449a501b2d9fcfb2fcbc0cb29150866805ad38f6a4aa1b6c4cd87f5872b8c735791953f3646600703";
+      sha512 = "143bb2f84cd098d64fc3be298e12194dcedbf8d074df27633aed2c6e2afd0723825aa20f093a29c03b7140d2aabcf4302d1da97563a12a42bf7fb0f57ec72bef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/en-ZA/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/en-ZA/firefox-58.0b4.tar.bz2";
       locale = "en-ZA";
       arch = "linux-i686";
-      sha512 = "0b278c62b2185a4a6cafb7015062693a0dad610ada1123d07e162456e4d942f02a0566ce525e68b639fd152c420b925ee3e934fd3c42ba25524b18cdeeb9af5b";
+      sha512 = "3c7cc04e7bcc83d6bb6960e553f026a021228da0e1d47431faaf88056e77a5e498adc7bd5f5a8676c90f797d32c21fb03ff6fa7c43b99f87bf8ad7e10f171b3d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/eo/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/eo/firefox-58.0b4.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha512 = "a681db144a631e6584340febc3de05803921b757f7c1d39ad5b8ff3d119ed8b71a4d70a43ac1e3a121e04102770d2796103aa127886753b2bbea723e22df7000";
+      sha512 = "5b59e99100ab2eab98a4e7223ec49c9f8d83b3cee5a51871c517234b189e55d253d9e8266ae76205fecd1016fe615b77ee78118ba6561e7e1cec20cb95c1b0cb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/es-AR/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/es-AR/firefox-58.0b4.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha512 = "40f5a7d9ba055f7eef155601f8a57e566c0829f32c92df48ea2ecebf6e10dd80885881a98d18a693643e2c00f8734218a7ef8908652eba1c4d4288f95a34cde3";
+      sha512 = "d8750980f581e88a52e4b7737514f464eaf921cf160c5a0a829d72a9ba3624321a845f6d5a9722bb1abd94a7061fbf47df317b0b8bf3553652ed8880ce3bbf30";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/es-CL/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/es-CL/firefox-58.0b4.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha512 = "be1e5b8c6e184519d0b10fe67736d7635b6fe8ad71ab78014e53ce9a1f1342a83aa1b18f535ecde2406e8be7a8633ea58af9adb355ad2b19ce0879c62f70bd40";
+      sha512 = "6fa65ea607e8f819869c1a5c2d4a03488d1b86df03da70a1a880c94fda0ae27498707192d5ac825bcf05b1b25dcfef9881046379ef94ce40fc9a185ffa651db5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/es-ES/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/es-ES/firefox-58.0b4.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha512 = "be0d2b2cb5f82fbaf10be63aa76a5ff9b9111b4caf0ef5222b3ad7d67d39f25dafc125352c00bd91bb1eef50a6f57e996f6a10618d50c5d1340604883bffecd0";
+      sha512 = "6e26ab24f9945a7a0de262282ba5849e61f3f65e3eefe1815d85a698e41ae56f7081fcc653e996a75e44c7d1f9f61772897560e7607a9de567eb4564ba2f707b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/es-MX/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/es-MX/firefox-58.0b4.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha512 = "439f679ddd8169d51e1c1f9ad32185fc9b33df0a1301af7bdf8982dbfc5410cf82edb4dfce3dedc214ab258d714da91661882e45b8220895aafcca171fa9bb02";
+      sha512 = "85b256729ccd61c949ee994b34ec196904d86797e9d53d44a46382a5e2ea596e50c9c13f8cbc16b5f519a19f840fc3130943759e03bf6b5775fd75a4db2d1496";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/et/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/et/firefox-58.0b4.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha512 = "2b80629eba503ca034fc4e9d873707aaa7668b2d4563792e3500acf89b35153fbd7f6406d12497b1ff1423e7ddc3bb4e0f3f63cc759758e544145f31aaea5a03";
+      sha512 = "c376fd649191fecf13f32beafa18231519d5f7bdb0d754268a5e9dc70f86c63df6346a87443d552cf01b8c4525f5151a506b44daa13c5b22dac710382d8f9703";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/eu/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/eu/firefox-58.0b4.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha512 = "03047624365bb4fc5bae68a5bec91a396da7d404731cbe09d89baf3079be0c4a9a2c7ff73d231f39e98689d5c4dc7290d2401fe14cb564ea53d063f79d7c151c";
+      sha512 = "5b7a1395cd3b0a50e82ea81420d51d1ba258c87a58ec097bae4195237b55fc733ba7010321348b9ac469e4f5dfcda36a31df0800d48e0afd557281afef2f5daf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/fa/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/fa/firefox-58.0b4.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha512 = "8758735d6bce447b8492f9a395da6f58c63537fcc946b17b8173554b6eaf32a41137011bbd44842b16e8053d55642feb880e9cd52dbe75fbd55dc592724a98a0";
+      sha512 = "41f41dbe60bd8c15510cbdc202201771913bfcb9ed789767db321d937c723b3f811c5fade587de8fa78c70b762343d77153e9fb3c69ea627404001bc137a6e3b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ff/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ff/firefox-58.0b4.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha512 = "5d6a1b45f69135dce282fc411237db713538830b00f6361f86a95da199d56f2bb351de9e59fb1d61a4b617c79e8a80adce3c3e57ba837187d4c368b79e414dad";
+      sha512 = "437daa5947a3f67893965ac1a21f5fe3d85932bdc5f6166d21ecfa50c10908da7b745e8076bdc90a0ab0d3a1405ad4690ca0f13a2d5bac59ef7fe9ebf31dcf1d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/fi/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/fi/firefox-58.0b4.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha512 = "f35de96ff1b8542206fb8e9942333397050a6e88bd0e6bca3c1e56fc4dc754dfac0b554b74188d316e6c820881ded2812efd9221b2c3d6497826ff29b89382ec";
+      sha512 = "669fd45fb867c75398896d84a3ca3ce37b2e4d7266ee9ee075b52aed65a8456ec1ba57fea8a824024d797328f84aaa920fe3266fa5b19676c9b86e0628a02d1d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/fr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/fr/firefox-58.0b4.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha512 = "118d6ae69eb686ed1d791463bb2ba025749068017de94a9d002d22b195ccb9e0cf0d042e613ca88c310e685070612a070308971e12eeb318b26b2335b13a6a33";
+      sha512 = "78c1f978030cba17610bfdd9e1e4167cd9cb286cee58e3c1c634bae569caec3104b8052f6b042e41a22fa86d4de605fb7abae0623faff62df1197d5e48e4cd35";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/fy-NL/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/fy-NL/firefox-58.0b4.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha512 = "79a22424fddf0add63c3a3528a63ea4c0c9d39f3bf9e35e18fc9ad4a57be7e7f675087f1a491698868d5ce57cdd149aabddc224b7b3078ad3a81e6ee6dc35b2b";
+      sha512 = "c4eb7ff4d7b28231f1ebe20c8e7895130c8a1580a58503aa0d84bf3d3051ab0dc082420fd42370618f294b7b49ebf67530270e09c4098c201f9a115dec553401";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ga-IE/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ga-IE/firefox-58.0b4.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha512 = "04b87f564be35d19135973a0e17c2db1670aa804ad8c76b40c8f3ccd670e0c64456d84cfec276dfc55dfa29db5fc0bc70826752bba756cdb597c7fc12da1d30e";
+      sha512 = "8597204d8d2606085af5a45906b28786e4a8190555a610829bf81c0e659c7a85bda0079ba3f59113435e3d8b295aa4148bdddfbfe407b4289bfa42f3e04a2a2c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/gd/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/gd/firefox-58.0b4.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha512 = "f2a66ee64ef80dfaf2c16af952be22ba9c11b3a2859b6a861e04ccc2e7863ed5bb1421338c1ce30ad9ca4506d6223190ab5feb194ee445e9fb09a11aa99a465f";
+      sha512 = "6c1ef2dc6100314b9429995254dd9bc30d9cd067b06671acf33667be09c6b05d2f7fe4bd1ab73981cc43db69fbde5a347e40e93b239bce9018ba8f7d018c4b09";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/gl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/gl/firefox-58.0b4.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha512 = "f59b462819ee53e8727863b3e4cc240b83ec5828860e3a0428b012eb4047ac837760157a7db60bd85486cfb9945185a2b8f637581e489d90bf140bef873dd9f4";
+      sha512 = "d052bfa10547e9da9638b23298835b9bc5eb80b4a3082e98a6f047622a9ecd74a447348443f774a73d8e4ed445af3dc3d20d05680cb73a3fa500dc026fae2f7e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/gn/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/gn/firefox-58.0b4.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha512 = "17499a923e6f7d0e63e4ff0ebee17f02c99f614da02d0ff8a737a37ecdcf69ba1798139c1b824d187b67b443e54701b1046b59fc6bac3757f86fd6303a778c57";
+      sha512 = "2f3e7ec8546068daf83d57f2520289437902dbf1dbb3b7492bb7423822be05f03f37ea974e27c90d1fc8c5fcba31cb8d008f65a88ce9ceab54e4c29870ad9a1a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/gu-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/gu-IN/firefox-58.0b4.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha512 = "605ef03bab50ab1438be938bd8aadd917c742a5ac0bebd14dc8388a6e5cd844b52e0ef23670537dc50c2f3b4ca20814a9e559e667f3baaf292ce3fa16ded26a4";
+      sha512 = "f3669ec10746cb854c2d11602e5f944c7499beb8f35c6c3b3673dcc7733edc41619f4baa1557ce5db9005828c0a1a93cdd7f9c1a19f287dd45bf495634703304";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/he/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/he/firefox-58.0b4.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha512 = "51bb0b64426ed0d46bb2265b18138dd0d5fdc58c2782d3bff4dd8ae13bbfb354648b346e07bfe2795a4fc31cff2df54d94ceb42ba0342a59218eb5444e9fc12f";
+      sha512 = "675049c4e1c42c0cc32d517457b4817f9b85dfaf1c895cf822540e25d933d805b685661f25dcbaaa24e35e2af60117dace4e80e91696f870c68af290d8998db1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/hi-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/hi-IN/firefox-58.0b4.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha512 = "74c921e0bcefd0c81616b8685ac3a0fc85129a950a917ec37c724fbd92df8099e79726639cf18235379ebd345f78de754e4b4e87d859e696aec6e780c607839d";
+      sha512 = "8007a7289fe55d0da555a63a884ea9dbe80d628e653d4c197323dc37606dd3e7520cd6e1e83f83cd6677e5748ca719970cc8c2a237b1a5a12e08a63eb4c9a37e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/hr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/hr/firefox-58.0b4.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha512 = "8c4b634cbacfe34a2031c1edf196201fbbf13f7bf22be2910f27788e56b0647598d805953b888869644f4ec3547a0813377d517676e732770684b057e5f76028";
+      sha512 = "2e1d69804448de4acbc897b40383ddd3aa10a77fe059c74d3bac340be5d7de507ceca376b9ca1a9164ab5ec338b534717ab82dfddc01b2298f09355027ababa0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/hsb/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/hsb/firefox-58.0b4.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha512 = "59ed77d9722413d8d75c8474de28660fe59d8990deb3c1743fca4fb1c18529173e0e7bb171cdd98df961792ca6368b91db26d6ebeb461543473ee5ce8eb7da82";
+      sha512 = "a2d46f4716d68831072cd540ef57ec034cc6fffd301078697cfdbfc21d620f87b2de6d4bc471fb1892d1dfcf8ec068ec824ce61cf45812cbdd60b9b51df43267";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/hu/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/hu/firefox-58.0b4.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha512 = "de8d917b533941220763d011fc9b38f0c0f8f32f09d999fdbe985017a002c3375b592865420e58fdc4a3d56f73206ddbbac568fb506ccd2e3cf4d2507e8ed315";
+      sha512 = "7f43399c0e2fce3d4f1d3a6b945749dfe67ad08e1cda2ab430f6b0e0a9d55b8d970f2be5e116b75f311709b30fe7f3eba2d5d2eb79b889b0d537dadb43733bf4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/hy-AM/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/hy-AM/firefox-58.0b4.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha512 = "ea76bd2eff30277dd06d606b0568dedb0f01c6330118da99fd6952f9bd5c8060a621687c66853b46554560b56f1ad2401e87e66bd44d1a85831805caf7ccebe2";
+      sha512 = "65b6400f6380cb507acfee6f9932b536d0d8178c6d10195df9e694dc7bb13a7da76e399ff703af821778e984ae0327729f01e374f781f54f79d0203094b8082e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/id/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/id/firefox-58.0b4.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha512 = "024ba211754ca36470ff316d626f46cfc2763b94dbfe027fec9dd628a0c617fbc9050ce7af336d22c962bcbb9190f1980b1381c5d3509485b4f7bb5780c6d15b";
+      sha512 = "87b4d16eaadae1e63bb27fcc3e7113d507839565238f2ab58fb485054c83521e1588c8cb56d25d23b49726df75e9cfe6fe579e965b05856fcec2d5575c5407be";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/is/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/is/firefox-58.0b4.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha512 = "d53d4d7545bca63ce99dc691481b890846c33f5efb802734514ba493e1b31e3b4ee9632a4389dc388c77692ceefa9eab4e9f85de1298d0337a6756ceb27d55a7";
+      sha512 = "ad1e21d2613e5882b0a9bf8a0625c015b7c22d0d2ea82ede650d567dffa8ab9cba56df3a51bda5305c45902b4e662b80795e735d09f37d382119ccf207d0b079";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/it/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/it/firefox-58.0b4.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha512 = "960bdeabd29fd9bfe72f9e2b5dcefc1c9577490636e9cacee964b8646ee29ce2cc4c9cb87a93f057e2a6371cb734920928bbab90e6c6738a19098e9e5a4dab75";
+      sha512 = "8aca4058758ef70fbc01a938986af21b9d88ad506ab5a5afb11010183edf84ef8772df6e881118e0db5cd9a07e6a195585dd1d3617fd0137baaf1ea505f8cb5b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ja/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ja/firefox-58.0b4.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha512 = "f9d889ff8a25259bcc28b1178ca511ad7cb0ad9d0882c8b3f6a04e98d5f4b63ad9b190cc66c184f93fc96e0f869bdb10cdabaeb7b9807d49c3f72b7c62efe3c0";
+      sha512 = "d065d0bf318da3971f601e17bfd8ac6be8e622aa3c20d92ce93d68e5471ed109784ecc4671ad718992c6271ca2a82abedbc60cced2f46ef1ef17750d8cff2ccb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ka/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ka/firefox-58.0b4.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha512 = "1ece76f8237065e712b9835d0ea15f2b7318f420f8e4d6f73496bd1dd9cc5fbbb4125a04b4b4cc5c36bedaac39fb844a101653efbb5d0555bd13c3a4ea3e9d28";
+      sha512 = "b42647438dc69b80ae0f3ba592849ebbfa387b7fb08a7952d3e3c6adb7bc26145d8f95ee345948df254927fb9a2c265342c349c8fe10b3ee59df2ebbb42b2441";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/kab/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/kab/firefox-58.0b4.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha512 = "67d22ff37a79716869d7b59e95806c4a9b89bb2e256e0f1549fe5d3bc9fb3909f7d1c23111e8bb84a9cdfb4e029414908a79a8512c49847fb1d4b20263ccb43c";
+      sha512 = "fd7ef67b4723f35280604ef2e4fab6c02b118e66594ecc07e05bbeb48c650a7ebf7a1563b324c15c2f38ddf1e11539d9edddc452d1766cf32d265501e4554827";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/kk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/kk/firefox-58.0b4.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha512 = "b9cc2b1c31ea4bfbf17c2c7b0452bebb830cd3b8cedfcf2739360dba562119e0eede3b660a403420f367287e94e0bb34f072ea13b1cd1b58681302267f299464";
+      sha512 = "14fcd9b0691a4f5c8e816351a3b5557fe41540f372f37528565b6ce3c966b63f8630a67091b34e5751f3e656a6791caee3f568cd93273a8090954739fb225592";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/km/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/km/firefox-58.0b4.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha512 = "afb6985ad592ad2d634c3f84b1d573bb87c59bad892f066ddc1bafb5cce7109c59403f3c1394b2f65da0fcd29ec897a3144ce1ed410f623354410c27e386ce06";
+      sha512 = "a22fcbf9ffcc96cb41036a6effb81a3940d47e19a824b316227cc95889f70a9bf251650a3c1755e8103004876a33733a7b641e47217642a757e454aabedd15c3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/kn/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/kn/firefox-58.0b4.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha512 = "cc85e9d276e4833fc962554e44a54ba8f5d56c387c37ea78f2f8deb1b845eae8ecaba1761726e209275d24c4192bd61e409c9d87320c1315665c095fb5231a9f";
+      sha512 = "85e073ac717a62abdc06c0a872528d857a293a41b262b8525c1662e84cb6720ca4e9726b70c4d273cc8ca0e42e4c123293cd6bd5f06f9695432863e58cb5aa87";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ko/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ko/firefox-58.0b4.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha512 = "3934a012853c70b77fb02689141efcba7679e87d115d80d1c7f5945027f082986e679f146a6acbc97ff5b5be6b0d057e3b3f8dc292c4e66a37d5c3972fe865c9";
+      sha512 = "2fef8f208d0694e677fab2efcc70d335462983c0a336a6053c510bb53f68a10d386a9499d1d0b0dfc5886961807078a3208ae113c345a3a983408552281922cf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/lij/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/lij/firefox-58.0b4.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha512 = "571334620261a36127ae1e7a03c6142ed22fe49a95e28534030882c47a7325ba8200b8350904fa0e501cbe0801c2bb1968b456e9982bef165d3db0e82ad34b89";
+      sha512 = "ab732b8e48c027202b415b58f8e821cd7be1d4319ac9885fc8ff01ee76a0625104222c93dce097d18db9983e2801e8ff12e2c8f8ecd7324e2794ec888aa941d8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/lt/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/lt/firefox-58.0b4.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha512 = "3a7a0f09b52991a4d8cc6009c2fb91f3f908989d8178b4b9909bfd90f29db6ba11f29ffb35f3f1e578f96d6be10eb0fb337d28188dc792e6d024e42a5a16af8a";
+      sha512 = "c9bb338a3f0f6afd4235f1df5259c81ac7d9809859b3b83eee12abbe967906640eda778dca1e2487bed82de0211040a1f575bcb352ed0d9c56643dd4f572e804";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/lv/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/lv/firefox-58.0b4.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha512 = "7e5153caca960317e039f8ad44f6eee4ac8f582ff2b957f70c9eb3d6967d62fb94e4b13611006d746bcb4611ec1b0a003bbf610d412f9e41f86a8ea19096b70c";
+      sha512 = "8673d7068784f9f4309899392b45010158bf6c6c86becf8ac78a1e8352865aa5d3a4fb65498b4cbc7c4a26e4a5968f05fad0a14f62a64965e5be3221c623a10e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/mai/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/mai/firefox-58.0b4.tar.bz2";
       locale = "mai";
       arch = "linux-i686";
-      sha512 = "07cbb84ad4537482ae8b1ddb00a86197552d3a80f6432779952bc9b1577c920de07e60f78272b1ee3889b031fff1c5a34e1c1a69d3fa0621fc53413242f80242";
+      sha512 = "f629b71faa465dfc988849053a47b919815ae9786b27ccc427edf750ee1043dc945f73e9c0eacb95b32ef21f1eddb684cf9e0a50c0608d474cb8beb5855ede01";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/mk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/mk/firefox-58.0b4.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha512 = "230ba5c56d60d1ec08092e9f6ae396fa836df56dff1aaed933a706014318fb13328db5d6b0bc3dcc030daab5f906d7760bb3a6af3c03422f724d627ab8b9d48d";
+      sha512 = "728309e6957fa417f84904599f2a825341dbbd6c55d7296bbe6b6922e5a84121d913d2b169e3b6b748a1b6a7366f8efd037c7c42c8d0015744437647b22ad161";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ml/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ml/firefox-58.0b4.tar.bz2";
       locale = "ml";
       arch = "linux-i686";
-      sha512 = "e4aff215ab6b3bbdbe08f7cc698f11b12bfdab232ddcf995681ef62dd9808789541e8ac7b9b71c003775b78451c06f79ebc45d5a85562385a2e449679db346f4";
+      sha512 = "d9e466d888ee00250ed62ffc067959e2ddf7197c8c99bbfe15805834b29ea2c6c37d190f8b77faa805b51a20986122c8d7e6f1eac280e1c4a10ae814ec9df507";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/mr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/mr/firefox-58.0b4.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha512 = "b2b44d4a205e39d82b453a35569da1a3f428610551d322a1c57e64da42d96ca2f199e8e01769a24628506cbf3b621cd734923f9760305de8e480d51f360f79e0";
+      sha512 = "8f7555aca1ecdf56ef68dd1b7b938a2a7f8129b738e80ac1b4eab672682bb8897d525437c24b05061835963c0e6a0996a82b2c425677322f9be7a8802002fcbd";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ms/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ms/firefox-58.0b4.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha512 = "3646303c3858e4c2a7dbb555495f5f06b1867a04a37cb8ce95bdfd998e7bc96d8afb8c83b1df7d945bdc8327cc8d7be3f3bd7199efbe23e58cc3e38608ff8313";
+      sha512 = "1992b25c9ba0f88c4eaf3897c58d27ba2f088ab064bb03e12ee0c4921e0dbac27c47df6040d7e2ea55a4d6803b1caca249c5ac60d781fa8ca5af9b47a9cc79bf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/my/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/my/firefox-58.0b4.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha512 = "afbcd9f8dce81267614855d4d59da02f87d369c2c0af78e28ebf25de18ea4eaa1412999fcf3d414ebd030f9448d71e48500a4e90aae03b3905ba69f2670b17d6";
+      sha512 = "30c7742490ad1788faa865f79f891ef2115bf5195733a12c06fdea0eb22d275875ee548fc003d58cd595cc93326ecd3d63938f700e30089fa4714dac80d3df3d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/nb-NO/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/nb-NO/firefox-58.0b4.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha512 = "747dbaa1919c1cec14d4e085f8c8f284fc49508ce82cdf9a97538a85aeb9b901eb9e160e03346a769ef760bdb2108b33a25a967a527dfd3758f25cf11bad2e31";
+      sha512 = "700900199c2212f4f9b8bf4be323b174ec5b93e95c2381f811f7739b6dab352236e9440ae5e5684a030d033de0bf3a7c5e724b5fa9d8d25bf0987cb6f0f2c423";
+    }
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ne-NP/firefox-58.0b4.tar.bz2";
+      locale = "ne-NP";
+      arch = "linux-i686";
+      sha512 = "f2c9c3abb9c6ef5432611de8ef48492fdf0d5c85fad9b17ca63b51434099a3e3024624cde8a6ae99c9da3fce5583a21c8e9ece60e8768d2e687efb7017b599fa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/nl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/nl/firefox-58.0b4.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha512 = "d882e7c1a49ba670535f17fc9ea99e7be4505d6dbd5d90855e4614cef319c38718da445afc411f1951ec3fc5d9a3b8799c64459a7adb588a29a126d1cd16d8fa";
+      sha512 = "1605aa88b0efc73de9fa9d56abc848e50b1d61b76f937ce1e54c333ff166f8c4ada08ab10eced2f2b50204b5b3d5e10a6af19ecb7332677e7d6d3b286705babc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/nn-NO/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/nn-NO/firefox-58.0b4.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha512 = "8bc137f953b13a447dfd419b9ee0e4005134437892f214e49e18f98e080d5413d1dc655bf0bf417cd7c8a09811d3e7850967662b9d0be0d3b72cbc92db7e2307";
+      sha512 = "93456cef39f2a525ffc90c6edd25cfc7760729c69ecca9cd54d62d5d11e8aa3cd68acd00af6df20f3a855f9b631b13014c1b57dbd225c92613ce05dbd54ccf6d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/or/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/or/firefox-58.0b4.tar.bz2";
       locale = "or";
       arch = "linux-i686";
-      sha512 = "34bbba4bf288f62654f88afc461155a27cc0316a920d7b8e42198054d5800360401c933624140cd569bb9864f9eeaa5616fe2530888e4717c964506ce66cce0d";
+      sha512 = "80172916d6150b04b411f144fc41c185da5bc037e35e261451a10ee3fda8e1df3ef2b0502f84923d1a1d63af28a1d7e8b05775dcfb79ee6670b98668f80a3e99";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/pa-IN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/pa-IN/firefox-58.0b4.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha512 = "1403e23fb95cf8449a149ecd698e768897a3733718dc1f6eb4590685263e2a1b54aaa3e557a968cfe71c5172bbdf7d24f3eb9fcdbeb431e31a1a26c0b9738e9e";
+      sha512 = "baac63b2080f2b39097c3c9455403d093fa9093683f0d16efb974b108a1d8d52ed096470edd0ae0377d7ead023945268077bade423b472cc00db2e174063fff2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/pl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/pl/firefox-58.0b4.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha512 = "a2d99c00bdb839e4ce89d1bd6a0334bee4b6c6d426c3054257824c46abb1eb3c1f283aa0a4a030f1865fea350a7032cfcba86e231d11ce06ec3066f5ac4d47fa";
+      sha512 = "5d7fc0fca3ba2d6a013736e08f5c96e1811fdbf1aa4fe7ca150bcd0cf7bf8c0ad927a26e5460178db5597430a8637598453172b866ff1d280ccceb6cbc6b4482";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/pt-BR/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/pt-BR/firefox-58.0b4.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha512 = "5768a805aa0b7780b55fecbd9bd349c6cd78efcbb3595acc7cab18d3356835e53e63e58e352c30c79b349e0b0c80be59509fa684be21f541cc67aa320e654f44";
+      sha512 = "4275fab79f815ad385966483b76e074422c4bfd724e37758932ba5e1e66e5dff7d10c08518b119f3a3579da4f8187951e1af4e77751f2a078bfbf4eabc7148a4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/pt-PT/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/pt-PT/firefox-58.0b4.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha512 = "ca4dc2c76af2db4d9a44f8ce9f29adf7188a799d00d2e8cb1bac807dc90930b06cc5329097ef771e4f070969cf42c3cfd65b32dfd3112f59efdb0071bc6292e2";
+      sha512 = "43edf16aea07c6e3cdc105a7087f832fa37a30a63803fbcc4e05f37538cc40ce2a63eaead8ddc4788221ca28851b0a87ac4482575178321b624ff361f7825a7e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/rm/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/rm/firefox-58.0b4.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha512 = "86af2317c04244c63f8182f46eb95abb1a113223c6d503c6b85c2fa9b596f44959e86323da0ad3a708f6c94aea4180246bb562f26c64a8c9b27d9a490d65a291";
+      sha512 = "ffb73645047bc7412b6c8a608dec5bde49c30e9f0537a615d1bcfdb29b89b13a0a548fa1dddf1d0bc9c9ecc158193abcdca7f6d011db3bd7c3d0e976a839ef1b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ro/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ro/firefox-58.0b4.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha512 = "2120d05bdf2dd8a702726e232fb3f94838befaedeedcb7c651d8d07047759b885904220173bfaaaa6d55b71e52085ce23156ad030992e8ae3981d47b41de046e";
+      sha512 = "a75470e0859648473d8b0b2525c228fad25376d6b5f769fba0c7834069e3129f01c5657f60f0e6547b6f7f0d6e4135a2e883294fda9fa23306974cd77160c9c5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ru/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ru/firefox-58.0b4.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha512 = "221b4170254ed9acd7edb256ae560060f640c7e6c02236e1925e38489e387f839c14b5cdfa2a0e4a0173e8b98a2ab57b7733a6fa361172166097fc84b260bba3";
+      sha512 = "622019d5f5923c4afdd307586cdc6fc1421d191e8f556adc93928cdb7daebe0d3965b2708c45c682c94355f62f30e8666e203a4804e3d9424f2ccc5d7c66f6a4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/si/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/si/firefox-58.0b4.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha512 = "ea216290852677ae93bdbfee42b65473f9e00797175b7e36f4766a251fb302fd69009888f36efca7d04ef29fb0d66e75bbfddbf25f7f59dbe1d6767ffeb0c543";
+      sha512 = "d63e495920480f3689bfc321e95aae68d8573d36fc2ae8e19bfefed1c65795ec79688e9e1d1b9bca6ad41b96f18bb18811ff1349549ae9fb8a395efb80661b6d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/sk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/sk/firefox-58.0b4.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha512 = "92071604add2392aa144caf61ad747d98be52c3fbb82c86f903772d470928f71748d8def2f367a8b6bfe04ac6769fc57f8de29210ae50bc45b75b94f5005b564";
+      sha512 = "46bc43e520f81ed541f28b72119af8267a9054a7fea8c6a8c141c22a1dd5ce07e600de47a5a26eeead1f343e107669cfe23a0ad85adf25cb7967abfb5910c90b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/sl/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/sl/firefox-58.0b4.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha512 = "94341abe0210c9632ebabc47325c55577e9e6a5f54b4cfb0ba9d19298dea1b3d6f70a68c3f82f6a4c371f8ddd6e088b18ea56282faeda0c824040e6c4cee0db1";
+      sha512 = "99b1d68e6fe473823d54d8dd9201b08472979aa58a8dedc824dacb310965810df17778da84464481c4408d1bef832d679d90945ab15470d2ca75ff053f12a0b8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/son/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/son/firefox-58.0b4.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha512 = "537a57fb00d61b0566d9fd344919b65486f7c767c93d0aec9595467cf9a081d63c8ee7d3c7c3a3409ddb08d57f36ae078e3defc79826779954641c895079c1da";
+      sha512 = "47845cba5489aecd3a9f19e9efa240ebce503011dcb5af7d9f13ea556bee656a802b4c1403dd9165be0bd7e54e5acec274578f097d0acde7fae75494ba867abb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/sq/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/sq/firefox-58.0b4.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha512 = "a4ad413f8bf4ea8333b3c182a5c02283886e395e58b6ac5a53a298afba0938ec38648b67af3009a44468ab6fa89b6684d86b4d83525f0dcbb470f078584b6dea";
+      sha512 = "fa2bdfea8fe05589d89e2814cca64acdf4bf357f13526c2dc467427ace09aefcaa8646eb76c994c2fa8098bddeeae105a5124f8756be85804ebc25a4462882a1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/sr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/sr/firefox-58.0b4.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha512 = "15990e14d69bc0f043f7bcba54c5c27b7562c8fa68c5c14e7df695382303ee6ad40eb6b22319e8f9110b59f51209e0c8a6357e257862a50d8d515ea7f414ae74";
+      sha512 = "f847fcbdd5d2492302d3ffb7d032e2647a28ab2ace366e99080b0ddb0bf1aee013a86a9c0fd6470f30e7cc683b9cccc68b4fb025df9fda7c8c59c35794d5c5f6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/sv-SE/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/sv-SE/firefox-58.0b4.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha512 = "690e94fc46c94710e488b1a8cd096927756026d0d6ea49f983883092e32f9dc0d2fdbaf6efe4c236cf750873b7907807fcec6826d2ce8b2473d0c4ef5461a1e3";
+      sha512 = "0fa888f3883c8e46652944d245941af475e15bc6a9ce650f13e1c488c971392c504e4ea3fc6b1a10775092dd6237ac150923b86d39f80ed22d8800f3aa45d487";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ta/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ta/firefox-58.0b4.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha512 = "839ac81dd6cde69b05e934a4bfb943fa5c65f86d4c7d64c58eb86e7911f81d93a85abc3ad732ae0baa9c7df76a906826a109ea15cb4ee85e802248b99b9ef1fb";
+      sha512 = "ebc095c4cd4d54a17d530004bce3412e9586338b2d35575e8eee7c3394b71da4c522191a4e77b7af9eb3df1bf767573e97ac9de4f383dff00d0f9aca20ea5db9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/te/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/te/firefox-58.0b4.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha512 = "58b1225e50a0d3aef4b1d2da5d494b41e5ee41f53e2878a4945daf308d452348deed4cf87641aa51e9c061393c239109d02523596efb8ef7c675c885d80298aa";
+      sha512 = "63c8251b2e187aa8b8cc7eb8eb9edabe9b55e1c1fc9f92ef8cb5b06265550b40da66d7f9ba438fc71f298cea0ee1dc6bfa51cafbd1d0d1ca111263000d461fa6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/th/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/th/firefox-58.0b4.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha512 = "6d0cd2b6cd315ca50445f3f87d1d2d2977bc34246481a58239f06a90253bbb810c0de488d064e80d3d2bcc475d34481c1f59ef0499ff59057b77c0cd67e71c7f";
+      sha512 = "8e927c6ba0c0386e2d19e8718cd4cb720f095687798e84f14f3511019bfb4a3c1c29cf150f92d54dac0d2165b19ca4ebe0067008e30c16528fcc6ab9eae582a7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/tr/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/tr/firefox-58.0b4.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha512 = "291f0c8f1241120a4fe4c2754ac82f443ef6f0d354f8b71b25b2020948a4de5b7ddbc87bbe2fc08b09ab1ec491a34fbbc69e6d472dc0114e369a99f967bf27c7";
+      sha512 = "6958dc80ba70db08f04ef1f0d907f0501d70f73f53d143e18cc035155570a9b7f4b36852af728e885ada4f4554ca543fb4407f43d921a795e8e4cd70236c6ba1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/uk/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/uk/firefox-58.0b4.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha512 = "a6db7a4daa79d614b2d7c94372aacc50b4068ad437b38aab72cce99aba668fb230d5b81691678e09efb645282118dedf25e0c94e9d9cd9ef6a692c43a288e119";
+      sha512 = "d0f73a1f8d6bc9797fcdcb2a0ae292cf4565f4dd37bedbf817708ca66758751401d06c12046dbbae5de10482f8b8e734d71b409aa7849629b5202844432f7404";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/ur/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/ur/firefox-58.0b4.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha512 = "cb69cf2aab416490b866e9b15b3706dfb81b003887456ad83907047424285f46d1a4b727766b78a633b33c6418c3f24dd9b53a90b151a1752709191328c0e227";
+      sha512 = "0a5cdbac8cd1ae4b921ed4d9572da222b1479c7c7153340f4a1623d7aa60a3c358d185fbea9c90867e99b6979a637e11353083fc167db441a0a936a3ed706dfc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/uz/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/uz/firefox-58.0b4.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha512 = "bb29f30171804b14aed28e5953bdda7bc94e2e1d23eb9af54c36937f90ff7bfd068abe4c065690aeab2ea61df08a59a5ed808e1f41e7d055b81235f8662d35ac";
+      sha512 = "5a9bf34988415b842aead7c858855e698ff191dbef25544a25d413e482097275339d7b1a8dfa281b3dd3b3e5b057d2bdd41bd586895215ed7dcab6831e1cd3fc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/vi/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/vi/firefox-58.0b4.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha512 = "b91dade05c291572c257be0a33d685fb48079c4c1dceb95d6b51601430717c5bdd4f962b9047c2f2a22dad38578a041025ad59b424efd1260ddf6f9d9e4d92b8";
+      sha512 = "69339f5c24965e6751c654c7ed363851a4154efed1b8c34f0d124f3cd68b32380a2e8ccf211daf20ce1ed4610c4fbae5bc5af3e9f923a40873b701d1f0ac5ea2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/xh/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/xh/firefox-58.0b4.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha512 = "771335861bfdb99f17ae6c8607e784e3901f637d8e4a06385bd2bab4797589377e8c1b875600e9d8434d6ce5a7003ba4ca154dced98228b85c6f70272c0b8616";
+      sha512 = "7d97475231c071b5aa65e4473d58d38d4657ac74572c708bc7663d8899fe56a3bb1726096fcfe263e35170cec35e74786c289f93cf9ea63b0b93b7671dd81544";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/zh-CN/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/zh-CN/firefox-58.0b4.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha512 = "d48c546975b92cc5c130e50b9fb3c84116235aaaed6ae8e04e975d8ed3605540b9ad640bc995fed23e42d271b9b2b598613b14822358c7487852030c5802dca6";
+      sha512 = "d3cb2e37897ec4614ad6ceaa13f645dca6c4848dd106342e82b134f99d5bd6d32218330720317d1337f36ccc7b314fed2dc474826bf7ca2de0957a64ca8e9cef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/57.0b14/linux-i686/zh-TW/firefox-57.0b14.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/58.0b4/linux-i686/zh-TW/firefox-58.0b4.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha512 = "9e731700c738f0db2390478ba293f78a98496c374cd871a0ae483c3911685f0cca1b89531c06177f739fda77ee94fba03f2d93ad4669ce219d215cac8429819a";
+      sha512 = "2dad1535a613c8eeceebab809210f90893bb1aeed901bb45fa70f68627c063a57a7e55467a9729728d1c1a3d8b117b08935127883f785dbe68942aa8a52a7188";
     }
     ];
 }
