From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: 3.5.0 -> 3.5.1
Date: Fri, 25 Dec 2026 05:24:05 +0000
Message-ID: <607128.patch.a7c7b7048407@nixpkgs.nixlore.dev>
In-Reply-To: <607128@nixpkgs.nixlore.dev>
References: <607128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607128/commits/a7c7b704840708a4a2065eff9e1fac24584bb045
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/data/fonts/nerd-fonts/default.nix        |  14 +-
 .../fonts/nerd-fonts/manifests/checksums.json | 144 +++++++++---------
 .../fonts/nerd-fonts/manifests/fonts.json     |   4 +-
 .../fonts/nerd-fonts/manifests/release.json   |   2 +-
 4 files changed, 85 insertions(+), 79 deletions(-)

diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
index 20201a32846a..09622e99016b 100644
--- a/pkgs/data/fonts/nerd-fonts/default.nix
+++ b/pkgs/data/fonts/nerd-fonts/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   stdenvNoCC,
   fetchurl,
@@ -95,10 +96,15 @@ let
       };
     };
 
-  nerdFonts = lib.trivial.pipe fontsInfo [
-    (map (font: lib.nameValuePair (convertAttrName font.caskName) (makeNerdFont font)))
-    builtins.listToAttrs
-  ];
+  nerdFonts =
+    (lib.trivial.pipe fontsInfo [
+      (map (font: lib.nameValuePair (convertAttrName font.caskName) (makeNerdFont font)))
+      builtins.listToAttrs
+    ])
+    // lib.optionalAttrs config.allowAliases {
+      monaspace = lib.warnOnInstantiate "'nerd-fonts.monaspace' has been renamed to/replaced by 'nerd-fonts.monaspice'" nerdFonts.monaspice; # Added 2026-12-25
+      open-dyslexic = lib.warnOnInstantiate "'nerd-fonts.open-dyslexic' has been renamed to/replaced by 'nerd-fonts.opendyslexic'" nerdFonts.opendyslexic; # Added 2026-12-25
+    };
 in
 
 nerdFonts
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/checksums.json b/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
index 761f565cc255..f6ce5a8c2c60 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
@@ -1,74 +1,74 @@
 {
-  "0xProto.tar.xz": "b6cd12d383255548292c12fc3f8b03e197407d8299393fb27e351aba42224965",
-  "3270.tar.xz": "41999d601d1fa41bc57c3e7e6050a137265d0f2d5770cf6218e4a2577df47ed3",
-  "AdwaitaMono.tar.xz": "0c50b1ec676232a0c357419c5ba55bf1bba886da66de77b4d028794f0922cd44",
-  "Agave.tar.xz": "bc0f26d74c6b0c9d70f8b089fec29721979378f8d8e10ca751351ea4e4a72747",
-  "AnnotationMono.tar.xz": "da61c4a57ab7270029aaa77441ee9e98367c6e1a0a32655e3b2fb170f5778378",
-  "AnonymousPro.tar.xz": "48fe768a075cd4bb8bcdfaa76a1e769d3224ad851b766848562af03a2b4e359d",
-  "Arimo.tar.xz": "9fdf073a946ebc4be1e122765fcd87c1e45951832f12100c8bba99bc7a4e1a63",
-  "AtkinsonHyperlegibleMono.tar.xz": "7a5e0110d25390b07082cd0361794c92c7afebd7e41427778ede62aecce5650f",
-  "AurulentSansMono.tar.xz": "b2e8e343eba89f9a919abc4d4ea412d3aca0b4a0b333a1ec9ee223684c7d62d3",
-  "BigBlueTerminal.tar.xz": "74ee813120bcd0836bfc460a27c93013d9ae14f85d154b9f441056ce9bbba415",
-  "BitstreamVeraSansMono.tar.xz": "56a9e35ede51a8b2f2ce0ab1754f35fabd48516f20de376055510e92ee6fd0c9",
-  "CascadiaCode.tar.xz": "f30f67f203f9da78df857ebe558321bdfd8fc313662c72fd9e9fef9d4f4c96e7",
-  "CascadiaMono.tar.xz": "f5a9cdde3d984c127b4ceb67c8bf5183064eb257549f7c929f3ea0c95d7f354d",
-  "CodeNewRoman.tar.xz": "e91d9b8c6218892dff79ed93befdc2d0fcac8d33fbc20d22f933b9401332ccb4",
-  "ComicShannsMono.tar.xz": "3c6550fe0b3877ea9ca27484af0c74e10aea73d155a9dc3250f11ff3dd4601cd",
-  "CommitMono.tar.xz": "35f8b7fb2279f790201433e71395e9225c2ef70a184eef75de8dbe53ea389239",
-  "Cousine.tar.xz": "23cd2c9de4b88c14da09b5560b2c9679f9892ea41b334a46c16fe7dc1b0620c1",
-  "D2Coding.tar.xz": "c1d4e7cbee20b9e55d2481762bbb8413124fda224cee26863b805fe2f863aaec",
-  "DaddyTimeMono.tar.xz": "7e029c49d6dabac0c64d80dae16eb3a0d8af79d709fa4c19ea63e4079403cf10",
-  "DejaVuSansMono.tar.xz": "ac98553484087191417a8f19325be99e6e6f6bb9abb19de9c9fe0fc5f97cead7",
-  "DepartureMono.tar.xz": "8c2cd61483ea1f63206fa4b63cb8b6e899ba9a9cbcad4fd7d573e4d781fa01ac",
-  "DroidSansMono.tar.xz": "47f928fa3a3931462546316332ef05c1d9953e24afa86d0841ecf3d18ee06c77",
-  "EnvyCodeR.tar.xz": "d077fa8752484fd4240d7504b4ac97f30003e205d894f5528d804c4aa4b764c7",
-  "FantasqueSansMono.tar.xz": "8fcf1584ffdeb31e4dd1801ababe5aa50ab7a975a72e7d0c692de2855213ec2b",
-  "FiraCode.tar.xz": "32226dc81bb30ea421cdc49ba2134b93c2b43096992c829504a3004d2537420d",
-  "FiraMono.tar.xz": "d66833973f8331b7f8bfbf0cb1708765b86e1fe7fbe398c1c54f42f824969cc2",
-  "GeistMono.tar.xz": "f964b9760e1a6aed98578979efaefadc40c2c7031bc4c90a65d14b4e26e15dcd",
-  "Go-Mono.tar.xz": "df35a387d47558fd2fe2fb67779077721f841babaf4849aaa9e6df36c870310c",
-  "Gohu.tar.xz": "82691235b83c2224b4f5b04fe6cc546bece8f2c4b2224688c93e4988a502ce5c",
-  "GoogleSansCode.tar.xz": "5a7453ead50c7f21193dc7d67a663912432a63ac7d2b419e94d2513f1a925431",
-  "Hack.tar.xz": "49a620c7d33c49dad17717a26de9d9ad40562329395faab0532f1545318a4714",
-  "Hasklig.tar.xz": "0aecbe5f5422798e6d70463ec978f192562f4cf62eb991ee2320da660c31a86d",
-  "HeavyData.tar.xz": "7529d1bafdff0c9d5105cb9e2982c7f83e93f52053accc881460c69930c1507b",
-  "Hermit.tar.xz": "a0d09a75096117f9fecfbd248499c9be37d56fb45f51446eb656ddc64f1fdae8",
-  "IBMPlexMono.tar.xz": "cdc1184dcab10037790148c99b0e7906c68aa89a1245560567ae16001a0c5b20",
-  "Inconsolata.tar.xz": "dc4a72c9da3e92ef7fbf288640ee0d59aac5f3984cf601b6bb1ad6b7ea496b30",
-  "InconsolataGo.tar.xz": "fee026067395d636a96afe5132e92e9425bac92643906c6b7e9a63ed187dbeea",
-  "InconsolataLGC.tar.xz": "989f6bd8907e5316fab8cecaa730d843495f6a181cc8ef638e5caab6df1c6f73",
-  "IntelOneMono.tar.xz": "f423d8109943b7a9e7155bb8ce049ab6956851001b402dba22144edfdefafe20",
-  "Iosevka.tar.xz": "b43fcd131673852bf9fbcca4a553455c8d14c161eda4fc78b52fafb3ed73cf4a",
-  "IosevkaTerm.tar.xz": "27027f7c31866b9d96edfdcf15b72fec19ede01ec29f03861c292c0df21a20bb",
-  "IosevkaTermSlab.tar.xz": "9f358f1cdf759b10a84a19f19703cd06c34ac9c24fc2448704943417b357c25d",
-  "JetBrainsMono.tar.xz": "0227b220360a6f819b9ead92343e8112b34733054782561af50cfba1e8afab63",
-  "Lekton.tar.xz": "59a333d4e68ae9c1f97c387ae9b7fda4bf48ba2d17c837dd1b143644f3cca365",
-  "LiberationMono.tar.xz": "44bd4028f524910af4206af32df981d57c8d8b1b883a1f7f0b02dd880174d9e1",
-  "Lilex.tar.xz": "d1344023201efb42a9d856279480448dd515786b9e61add02977150858268c6a",
-  "MPlus.tar.xz": "d29113599e7db96ada593ab7ac6701d235706da063c0c69de654bdeab930108a",
-  "MartianMono.tar.xz": "0c3b003f5f61e8ad685e34994eb4b219c68f4d797d337933c66c01813786c9cf",
-  "Meslo.tar.xz": "24cfe8148aeb600891f1d81180e77ecc967a814cde75dc7e63ec5bc2b0ab3eef",
-  "Monaspace.tar.xz": "bc34fd1998deee7105573e4604ca3fc3d568c1549fc6035c53981eba4160c0dc",
-  "Monofur.tar.xz": "1a0b9ba4a504f6a6547069938b9deb8c2a2e8dbf0704102a2e5c3248cf2d28ed",
-  "Monoid.tar.xz": "3e1f449f091eed114a8f85f3cf4ba4d445a4071081323a3b63c1abcf47a2ae58",
-  "Mononoki.tar.xz": "52a7c186e161a818232d9ad2f50bcbaea3fb4d6e7c844f2aa16b756a7e762e46",
-  "NerdFontsSymbolsOnly.tar.xz": "b7ef2283462b435f1fe91d729dc412d5dbe34269dd2c7f4e1d803e4105c8d883",
-  "Noto.tar.xz": "4d81167a7000592d7c667c4ff05169c306d134d47f5b115c60655b1fc574fae9",
-  "OpenDyslexic.tar.xz": "6495efd107d4a9e5c1158c2db5ad65b3973fb8c6f78044990e20c6f78e26b0e2",
-  "Overpass.tar.xz": "687e60db0a4d27cc111070d7b6aff2ed919e129f25e8789709d76f60ab627059",
-  "ProFont.tar.xz": "fa30a93281b412176af699b231b6dadf6313835bb9ea986bf977d04676afe07f",
-  "ProggyClean.tar.xz": "4d94d11f6471747f76bddc78ec3d877edf50e96e5700a23284b436361e0380af",
-  "Recursive.tar.xz": "e3ed0f6107bcfc1bf8599f2d54e97978e01050982b36533f2ed880567672df31",
-  "RobotoMono.tar.xz": "8cae18d31d25293099d8429de177fc1f1ccaae7a694836304990b4dd20fc27ab",
-  "ShareTechMono.tar.xz": "5a5a88e17324ff1e2e39983f938439b9297887ae66a9710547b8065c9132b8b1",
-  "SourceCodePro.tar.xz": "876deff02b4f21c4ba02da1dbf2c384e1d6113326ea777e7537d2a54029da3e6",
-  "SpaceMono.tar.xz": "19695ebda56e17762a08e50de3fb6a1ee03a9b7658abe37e7ff33f0a9862e845",
-  "Terminus.tar.xz": "7d9478d61b65f9c91aabf8349b5fe17693f464b0845fcc571fbb1312e711f5ae",
-  "Tinos.tar.xz": "277ce05aba5482769a4568a2a0dc8b6a6acbb619ed97ea0d91617eabbdad7111",
-  "Ubuntu.tar.xz": "558f2b2eafb0954a54e73e04b8c3c9ca014fecd5583a2ccdfc1fc401c58d25c1",
-  "UbuntuMono.tar.xz": "e90f9a753ed4ba6266dbb59c2383885b568985514060917029f90e48606bbd2c",
-  "UbuntuSans.tar.xz": "256b5b22ead7eb3127461a474cab7e5c3b6321cf2d8f0257e606709ef5b57eec",
-  "VictorMono.tar.xz": "37f46ec119b6ea329dabefbc20ce76428d290fe5a12f29f54ff037bdf5803514",
-  "ZedMono.tar.xz": "766faa962afb588e49063d130cb67925fc4f6288fe84925a2b470179650e4718",
-  "iA-Writer.tar.xz": "d7f7440e79881a67f95ff2dc6e914a6e669bcc9393206db79f06671eeac0e4ee"
+  "0xProto.tar.xz": "3f2d36e4fa8b3af2f97b14b57c5b0f57f4c1bda5a59533fb913a9ff3344db7ce",
+  "3270.tar.xz": "0be3de53807798fc5bdca90eb972225b0b3880bdd9b505121b3c06750a08b698",
+  "AdwaitaMono.tar.xz": "409118887ec166a2342c184ade6734faf5d236a097742cb7085ff42826a1dd94",
+  "Agave.tar.xz": "0b29420ed47a4cc9bc2743d454ef17ea645ae31e6c348e86154d994b6ccc756e",
+  "AnnotationMono.tar.xz": "bae334fde071ee7450cc8bbdc20fc5663a81466dce54d66f93815a48f59a308c",
+  "AnonymousPro.tar.xz": "f84f067b4de991a14afdbd498e106239c429a553a27e76a364048638f2e1de70",
+  "Arimo.tar.xz": "997706a5e98185d9b0b74ef9593c65c6c3bf775721ade614f0bd156aeca6bace",
+  "AtkinsonHyperlegibleMono.tar.xz": "a0fd13eb48ff2c7522f652369d2add4d285903f600525c6bb72be5cf2448ef55",
+  "AurulentSansMono.tar.xz": "0cb5bb092b1a8b121762c9e8da70bd2b31a4ebcbc90b85cd34d7f883d7825048",
+  "BigBlueTerminal.tar.xz": "5c2589a37394459fe2207a6e46ccb5c37a978c51c6a5a2f92985a1356be27846",
+  "BitstreamVeraSansMono.tar.xz": "a4827daaa24be2d8f7831b5a65b493fa3ec8e1e92a5076104d8377f94f1b3ada",
+  "CascadiaCode.tar.xz": "ae598e9401e2846aa3ee364513715de0490b844a4b54f0768991f45f23aa8369",
+  "CascadiaMono.tar.xz": "e4fe0248bbe2558e907d26b55ed287403972f946239a4ea3f7a8afd3365ad6ba",
+  "CodeNewRoman.tar.xz": "eb902759ff5bc6c4011821c566f4001139c7c571abeb8990f3a3cdfdf661da4e",
+  "ComicShannsMono.tar.xz": "0ca2a0aac547d52a395551a19c2bed0d6ee9541feb06c90cbd48f314ec995045",
+  "CommitMono.tar.xz": "7ee1e16909f0fd05cee30db4299753c33a6134c418c828d6d8523d246ee3f836",
+  "Cousine.tar.xz": "4fdef49cf4f77b5ba96be58f6304239573b8f679bc64af4a4ea423d5d09c5c33",
+  "D2Coding.tar.xz": "acdc66f5df6e64a7e1d41f89930b163da5345cf45f7dd08e41a98da255002c95",
+  "DaddyTimeMono.tar.xz": "d5c67428e6aefe687e3400e5086ff5ad5c5b0c166388a67ba0e94a57a9cc154e",
+  "DejaVuSansMono.tar.xz": "9d3f2d60faa790b101903c2984b89c11397fc63b9ce43f2dcd25ffed4fb44e5f",
+  "DepartureMono.tar.xz": "7d2d86db20730e26ee4fc926e3c64429d6f9da6fce91e74c325fe1c5ee74d9ee",
+  "DroidSansMono.tar.xz": "8e383ba1fde4e413996dcf47fbfaecbf544a7de940147a03af61fccd9ec9b8c4",
+  "EnvyCodeR.tar.xz": "911b420bed40268b4eb3c8fc1aedb1ccf498c3496dff645d72a5995f1e65a9a3",
+  "FantasqueSansMono.tar.xz": "e7e0d7bd558a4e1cc0b448b8dfc6ae0bb7977683aaab6ddab24761e274d0a3dc",
+  "FiraCode.tar.xz": "68e3bd6164864b8b514605bc34e3a87ac401c8c48682fcce6478c70263340207",
+  "FiraMono.tar.xz": "e3112075b65d9a900ef6ca562c30f1b5eb1d1a928e97de7469962ac8c45e93d6",
+  "GeistMono.tar.xz": "d3ba4a7418cde16963fda0caa4f7ae866c509e0a864ec21e393455e1906e070c",
+  "Go-Mono.tar.xz": "d993c556cf0e7c4b2455628063a5adb441b3517a297783185c262d77900d70dd",
+  "Gohu.tar.xz": "b56a359a7562beebcc443d2a1c3f57a29e1ac7ffb47da17eca1fa028a0017b5a",
+  "GoogleSansCode.tar.xz": "b5a2a79b6ac0f021049c63b67bb42a1dcf81d5bc4e447fc6205c79d969605f42",
+  "Hack.tar.xz": "cdd389472e10e2261520140ff1b382b4f8a226af5fd0b2735b975d31151d9c3c",
+  "Hasklig.tar.xz": "25f73bb44cf786939f6fe13914ce220ac0d8a1ffde7fc7ee87090854c0f3d83c",
+  "HeavyData.tar.xz": "5137500fe224d8f7876557352136c0c9eef94b371ccea78cdee6aa0160e2e254",
+  "Hermit.tar.xz": "61c1a9e87216eb25b69171cd8f39098be86306ebdf65b3b3a273192f3a3bbbb0",
+  "IBMPlexMono.tar.xz": "3d226683be9fc35f98683837568497f300307bc9b7aefc1617a368f190ef963a",
+  "Inconsolata.tar.xz": "be1903b0016d398e3dc5b25814438b8d0fa44ca9e0ac5d9775130f406345d586",
+  "InconsolataGo.tar.xz": "479de68fc16fc0c12de1ae1d27bf76a459a072ece092cfc3a440b6d58f7d2700",
+  "InconsolataLGC.tar.xz": "a44973ed4ae5989d07a61783febfe9ea558b14f19f9484b74f2f9f20f597b4e3",
+  "IntelOneMono.tar.xz": "792614cd446b3044e8043abab487cc604233b307a49ee61460b57bdc97b90f39",
+  "Iosevka.tar.xz": "3b94ea1dc3955756762f977b7677bca671947dd56bc755a6f8465a8e83b5f257",
+  "IosevkaTerm.tar.xz": "054a4a369cdcc5d57e9bc91ea56dfefd66c71c253dcb0c0d7b72c0810373da26",
+  "IosevkaTermSlab.tar.xz": "a31b73c260b5466a534c0a5e53e97b871353a93d19f37a5a522d11218313f95f",
+  "JetBrainsMono.tar.xz": "04d5e8f903693f9dd13e16f867e994834e681eb3c72c0d337a770dcda09010cf",
+  "Lekton.tar.xz": "f69eb88d4f002ca3ea053551ae91edb522671b460662874c43ece6a7b8aabbe3",
+  "LiberationMono.tar.xz": "1106e496fb06fdc9bfc472c51191b5336cb56250952593f806486196efb71a66",
+  "Lilex.tar.xz": "34ba9564bcb32c03d2d8e1404e72c5c4320fa99231ba99f4c566a24224f350a3",
+  "MPlus.tar.xz": "e159e842616b340d88e402524a1f78795bb36e445a2c54967900fc462fa602dd",
+  "MartianMono.tar.xz": "804a5a458856725d45a03d96a778349e8c3c9a4a45f5df023f294e196fbe88f2",
+  "Meslo.tar.xz": "6b6624632dc6873dfb7681c3f818e7c01ab601ab707690b6440933bbe57e2b11",
+  "Monaspace.tar.xz": "7cdb44b7cd3855a231641b3cc4cf38f434d615d12e1c475eb86232868c667dc0",
+  "Monofur.tar.xz": "2df31b59b5144b335de6895e6f841cedfd5c2e336b3b08b004033515e4003be9",
+  "Monoid.tar.xz": "235d997cb92171296eab51871824a9c0d1a673a01f89a88312e1c0540ae3030d",
+  "Mononoki.tar.xz": "84cf96bf81645f97eb11a410e6febad864784a0a254bba4a348d6ff9665a0114",
+  "NerdFontsSymbolsOnly.tar.xz": "01172f37db8543edb102e5cb5c64101c9f4686630804d49b419aa07b23a69996",
+  "Noto.tar.xz": "818deb4370c71315986b7d7a92c0dc508dd785a8d57f7cdfa871397a3a3834ab",
+  "OpenDyslexic.tar.xz": "5f3b8c84ea93982c28fa11d74a6b7e9d90f13f6eb3e228c4603007d9c62aea78",
+  "Overpass.tar.xz": "ee7b45d4dc481371cac12d0de5c2408826c21f3031b2ef826fb157d077f7353d",
+  "ProFont.tar.xz": "186917bff8fe3d7aaf6a0151e7caf76ef2962f2dd825454dc42c3c7285c8f821",
+  "ProggyClean.tar.xz": "b7c0b6d558f92764fa26481d557ef867e6608e932d951a2aa8705b9fc6a50fd6",
+  "Recursive.tar.xz": "fb1e116c950b021c42235345a23380b4516b8bb318c57ab0085bdb33068feb56",
+  "RobotoMono.tar.xz": "61f53438b240a00c87c92dc2c372db0bbb264473b36a8144ea62babf787f8383",
+  "ShareTechMono.tar.xz": "002de1c65aa0b1d61e71ff91ec3afc45a88cfeed26433796f00c8d264be66ffa",
+  "SourceCodePro.tar.xz": "50ead7bb7addce27cf4b55f4fffb669b5f1899fece675fad623a2a75a478c8c7",
+  "SpaceMono.tar.xz": "c7d7ac234030c008dbd7a47bc577e624b8d9ae367860c0b4ba148b33374e74a1",
+  "Terminus.tar.xz": "80c6431f5789a72dc7464ecce3ee820cdc0f0123585befada87b13876d2fda90",
+  "Tinos.tar.xz": "70c5b9b6fac0c3bbb645b1470171023ddccd33ed70105ef41373f7af66f01129",
+  "Ubuntu.tar.xz": "e84b2dbb9e6303e6ce45f0c80e6a083b31fda329fd0de0dd21fb8f851be141bd",
+  "UbuntuMono.tar.xz": "9c4d18e23e1ff809849fa0afec79ade67c58e22150c95ea373d22598c1ddea18",
+  "UbuntuSans.tar.xz": "abcbf48bb68e2dd09d43dc0ea04f6878cc8ee46334a9f9ce52b51e06f31aa0d0",
+  "VictorMono.tar.xz": "c6c52657921835862314b7edbbccf5695146c1e6c5d3507c3deab88e555215ed",
+  "ZedMono.tar.xz": "0411af0883248778335d34bbad8e400466b638d5d896e15c2eb37cd9d4518321",
+  "iA-Writer.tar.xz": "c6df9758b24f50eed8edbd17df72b93dd68a55b87d4791f7e777b95b52848afa"
 }
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/fonts.json b/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
index 578f91baa555..3670eaac726b 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
@@ -392,7 +392,7 @@
     "version": "1.21"
   },
   {
-    "caskName": "monaspace",
+    "caskName": "monaspice",
     "description": "Five matching fonts all having 'texture healing' to improve legibility",
     "folderName": "Monaspace",
     "licenseId": "OFL-1.1-RFN",
@@ -440,7 +440,7 @@
     "version": "div"
   },
   {
-    "caskName": "open-dyslexic",
+    "caskName": "opendyslexic",
     "description": "Designed specifically to alleviate reading errors caused by dyslexia",
     "folderName": "OpenDyslexic",
     "licenseId": "Bitstream-Vera",
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/release.json b/pkgs/data/fonts/nerd-fonts/manifests/release.json
index 877c7a538e10..3df20823e079 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/release.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/release.json
@@ -1,3 +1,3 @@
 {
-  "tag_name": "v3.5.0"
+  "tag_name": "v3.5.1"
 }
