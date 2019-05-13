From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] texlive: regen w/latest, not snapshot, update mirror to match
Date: Mon, 13 May 2019 20:50:56 +0000
Message-ID: <61469.patch.98d7b7789a3b@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469/commits/98d7b7789a3bdf67618480a5501ed4a5b6f00d56
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/pkgs.nix | 679 ++++++++++++--------
 1 file changed, 399 insertions(+), 280 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix
index 03c736e2855a..5a07f6e2dca6 100644
--- a/pkgs/tools/typesetting/tex/texlive/pkgs.nix
+++ b/pkgs/tools/typesetting/tex/texlive/pkgs.nix
@@ -16,10 +16,10 @@ tl: { # no indentation
 };
 "Asana-Math" = {
   stripPrefix = 0;
-  sha512.run = "c1eb5cc8e0185f0cc2d59401f923dd58aa97d49985f6cc3bc964374c91ba143481ff7d4e312b2c0452eb167991bc600243c528165f5c74bb7bc0af8ba3884271";
-  sha512.doc = "7d962b02b6db5f37639b4278c7dec43cac6557ffa8d902173d75582b94195ebef58fd817f2eb4f613c24bb94a85947b1b835fb75f5abc795ec4141ee9d6c00b0";
+  sha512.run = "e1ee08540790685aab85c8acb407526f5936478c37d86b266728fdf39bb906bc7f6566bf5eae90b631eb59f59d65d414943a6faab922681199af76102078ed4f";
+  sha512.doc = "69a6615dda5f7e47fdff1b0b1afc4211f749a929b81f19a554246033e6f5f4a482c3c03a6903b64d83c4daeccb70983dacb35467047a467314637e65a19c917c";
   hasRunfiles = true;
-  version = "000.955";
+  version = "000.958";
 };
 "ESIEEcv" = {
   stripPrefix = 0;
@@ -60,8 +60,8 @@ tl: { # no indentation
 };
 "IEEEtran" = {
   stripPrefix = 0;
-  sha512.run = "d90214c1fa4542fa5d4a44a81e53a2a95a8d19ee91f21c4762dfe8fa15cc4f7402e2aaa6eacfe818b43414aa1846911966db068c7140b47ee625f5ef61ac7dc3";
-  sha512.doc = "81d5a3701fda267f6b4a35508634c25158f957a5bf7e4bd5f76334ac3ad6d68d2694712d27ace1353508f91d658e4ab82832d91246c1d20eeba673635946bb1e";
+  sha512.run = "7db183824e4a62a9f90046d62d33940573a25d2ebe72de0d57a68340e82e2b4b21fe74e74608cc73fe53b0d889019884aec8e1b11060849a38107280e0fce2f1";
+  sha512.doc = "0fab8351fce31d36fc1cee91feea7d09e1acd78d80b0500d8c3fc7f3ce322055b952423e7f39d09f86e99b22aa24405ff5a0f00207f88a3cae8cf39593e9b326";
   hasRunfiles = true;
   version = "1.8b";
 };
@@ -210,11 +210,11 @@ tl: { # no indentation
 };
 "acmart" = {
   stripPrefix = 0;
-  sha512.run = "7e763332d296076957977882331af207566c2be1f49dc0018b37af8f9dd4b593e355176f2177f61997f20bf80b268604d5e721bdcf9a737c16a9dd184776a0c7";
-  sha512.doc = "ffc55424717be86a6c0c9e71db775ed3cba6242d8c6369e5bd4d11e33cf24568380239e244af7adab97c06ad8c8a2e9359fb1e2d4f2f9713ae1e08f74d1fd222";
-  sha512.source = "2c2e9386c01577177dd1f772c480b0abcba7afe31c1aa4a2151c4c8cafd78bab0bff67b589a34f64866c7bec41efea925d52e9bfb66b42cb3bea03e148430270";
+  sha512.run = "302338c39200245c70c6f3f75b3867cdcd10b6bf01f27ae34a8fcfbe58c40f2c9d8dec8a4ef3172ffc6a9ae5f1f79e4fc70e64916ecb1b87ba9982efdea47c48";
+  sha512.doc = "ab83de635f6d0341d0b8e8c7f27495b188efe8f0f63420a6cfd2e1c2ed6068254942cf5eee30df29ba22f8b4523c08c7fe444c3c0a9c37b869578309d1f73143";
+  sha512.source = "6d6739e8c0ff30ee3413ec3bd3e9a0a87733c80ad78613fcb01971ea52237f5c09513fec0debb271b27720088bbd6c51ceb9e318d9d4823b2a5ebce56f16e6aa";
   hasRunfiles = true;
-  version = "1.58";
+  version = "1.60";
 };
 "acmconf" = {
   stripPrefix = 0;
@@ -278,6 +278,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1";
 };
+"addliga" = {
+  stripPrefix = 0;
+  sha512.run = "b54db5b075c2ba2f632e40a1ae2d840b0a61cc940512027effa2b2b3cadfd6dfa2407e2580a462b98f48cafed94281d39613397ed34ad76f54d6a7e8b614ecb8";
+  sha512.doc = "572d9aa1396ac80be2cd9ab0bd317759805a6541b656e19ae36915a6277f9a4ff2987c84dbf903133e0a5027f382b0ed48fc882ce7a79df7a27cfe3082d2a666";
+  hasRunfiles = true;
+  version = "1.0";
+};
 "addlines" = {
   stripPrefix = 0;
   sha512.run = "5d0a438fceef1481633f37824b686422e5000cf232b7dd24bba0f30c8d62b583daf01a67242283f2e4fe971438c061acad2860f50ce1438ca32677d497db8b2a";
@@ -671,9 +678,9 @@ tl: { # no indentation
 };
 "animate" = {
   stripPrefix = 0;
-  sha512.run = "6814db78f8ac8cc48c2eb9bcf93d635bfb090040c129558b49fba52b25edcc52b3da6dadd802150fc6a484003c47cea974007fb048f6c90a0a9d579a6cd3d404";
-  sha512.doc = "4838df3e60c22090a3c30de4d8e04bf7170159abdc77878481fe549b2463d2c9fb1849a81b86f4d0406a72ef3c1f9d25c2e0940986be4a34b7327f1b01017cf4";
-  sha512.source = "4576090efc9a1e149674349b1aa2d34a0138ebb86502f95041c7b44953afe39bdeef831f3f075e72eee96a211df1fd2d2302e16485a6b3b008bd8f9e58348d6f";
+  sha512.run = "97e74ddf4df18eed4b36057821214d181fc1f6c31ffdc5a840148dabdd86e06ed6e9be3d36ab55c7b3ccb129043adcf415fe4edf8361d135b8f7bd7af0335ebf";
+  sha512.doc = "871679e499889a7162d5f05faeaabe33d36eecd6e2ab5e280dd20d1ccc1114039db94f35760558cbfa703ba519e88f96649997939a55384f743cc9c71310f61d";
+  sha512.source = "4e59d4767943115cac1d7d3a788a33c308aba18f27f0a66372a41ddc3abc2279974353e4a074530ecfc617105e7f06411d539f42efd4b2abd99e9a4bb5f19249";
   hasRunfiles = true;
 };
 "anonchap" = {
@@ -819,6 +826,11 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.2";
 };
+"apprendre-a-programmer-en-tex" = {
+  stripPrefix = 0;
+  sha512.run = "deaf9ad3580a803fd5fa7cbf8f8a11df4d350b7b90ed880317d1e67290ce8b48bf783bfdf470076b672cc5e257bd10d69d6361c7959d81f9fb759752adbf2a6e";
+  sha512.doc = "820f1ba9f635e05a25167203a1f27d13c380281640784828c27ae7366816f309c6d3a630abf3ed49ed996357064878c735c9d7c17bd6dc262a21a420fe40f77f";
+};
 "apprends-latex" = {
   stripPrefix = 0;
   sha512.run = "fe9c7ee4cc8cac1ed932388ff75066e4166e582f92bc23da4a4f6049f3cfd8c100d6ab6c0b3c661dd76038a9683eb3207f94f54ea338dd172027815d6945ad94";
@@ -894,11 +906,11 @@ tl: { # no indentation
 };
 "archaeologie" = {
   stripPrefix = 0;
-  sha512.run = "09368cfb9333e192c54cf7a50744a39eae485361fd5452e7268506b0bfea24b8927a17351bb6de19f12eb7a7cc5e0a57f9cac67cf3fa9462c3d46be7bc1fc1fd";
-  sha512.doc = "089e1579690333ab8fcf75501b664b9b9b0c88bba5ffebcc748fe1ea292fff74c4db55d5a1ac991fdc9989eb54b621274dfe94ef04402685ce0e791633a6846e";
-  sha512.source = "e101c54c666547eed766f14f67f1c3621a0d0feddb0cecfd90e7d119f803f555d8072b30a38fc018501e277ded1827d1f94902cc41cad197efe87b7db267e462";
+  sha512.run = "4998ea296e2a3e6c94ffb23b8ef981ff88f49f886063fb6f7ad6a549dff1624bd23f0615ad7ce44358de7f79b87b02b5d90800c48b8de607399403c045750d82";
+  sha512.doc = "4d8e3d71d6516654dc96602dd1bcf7eeb0bcbb26fb87efc4cc8c78655140ba28d1d68b1fa42bf6a653e6058e7c648a190e18abb7a9ec1b467acf885d71db38d2";
+  sha512.source = "55e8e5bfb8f0845750a3b13545c979367f34a6de44e8714089c95c3df34b4b07bbcc058a30ef941d9e835b8a3e2070b92822a575f472410f388fe19780e08618";
   hasRunfiles = true;
-  version = "2.4.0";
+  version = "2.4.2";
 };
 "archaic" = {
   stripPrefix = 0;
@@ -1049,10 +1061,17 @@ tl: { # no indentation
 };
 "asmeconf" = {
   stripPrefix = 0;
-  sha512.run = "2aea755c87ad162174a18f1cddbf15e5e9826db006fa079d84c059db51d9eed4c50fe938fbaa6db4bd60a0975fe222468a02465a2a0cdd1983130166195982e7";
-  sha512.doc = "f5fe3ca94f71a5032b7c3b14fbb6dba64e47cb6b510bdf728f8706d5cefef5567f0f878731c1aa3b8d901ce7a86dca8a77402a931eeda6a3331e1e2a30d59ac8";
+  sha512.run = "6ce0e08791d73734123ee466097848f029c8432f5707ba42656ab8553b7fc346bccd8efd18133e78fbaf5c5605f9e8f7eba446459e66abbeeb8acd8bd8c3802e";
+  sha512.doc = "1126b93cf825d35b21aa0bb3cfa1eceeaece2c272ec647722a6a917c895e7e646c6e8f8a1fa91de788e879ef00559c856bfb8eaf52369b2d4defc81c0c3899c3";
   hasRunfiles = true;
-  version = "1.03";
+  version = "1.07";
+};
+"asmejour" = {
+  stripPrefix = 0;
+  sha512.run = "5bc4432669fc78a17204ff869a7fa4f0b631c0b288c6774710d008881400dcd5014baba0d935aa13e0f98fbebe086f3778c6a1ac4c1e342e52dc9412223a79cd";
+  sha512.doc = "b2bd6472726173a6b3c639bc1f74d9baeeb40797c70e1508cbc01f85c9333185da269a0492bcaa22048585daf70685688b7535751dd70783d18f12a39706c5b7";
+  hasRunfiles = true;
+  version = "1.01";
 };
 "aspectratio" = {
   stripPrefix = 0;
@@ -1287,11 +1306,11 @@ tl: { # no indentation
 };
 "babel" = {
   stripPrefix = 0;
-  sha512.run = "7741fcaad79fd74f9e76a1e561c43295d80181e87eb11a02595667118c4d2311c7bf180a647248139cae0b0af24f1beab7517af96e2c1420dcf24b8f83cf3aaa";
-  sha512.doc = "afffb9c2a4a880190b9e62a94c0f4ccb7873405f8e11e9c84d08cb25616074f232be56bc37ce854842b40b30e6006b510c04ff7243955115e7e40f6ca2c30bc8";
-  sha512.source = "c667d029186f7b6ac428974ce02dddf5ddbd52802ad4a482de3f236855e2cd96142951155ebcaa312abe3a488cd499c05b00b7cd4bd7fa7beb1cf2600695be4e";
+  sha512.run = "fa47183bcb3d05024fa28e4d6581c42b0be245af122b7320e8157b847d524717ee8604948ea1ac38039318b6a4eb90ffab183cc5be135aef21894a72488122d0";
+  sha512.doc = "9589f48f6dd443c0fb87f476e661b761cd7b128e12750e33d7a724c07529af003ac4b20ba2945a29c08b5b521a6254e448153cf8c66e4f72f6395438afbded9b";
+  sha512.source = "5768726ad5422c88bd4862510771a2f05c5b00e4ff3c16110b821c24642c4dc49ae719278640aa62e2970344b4f94ed61a13d201040beb6f64933ad93daf60db";
   hasRunfiles = true;
-  version = "3.29";
+  version = "3.31";
 };
 "babel-albanian" = {
   stripPrefix = 0;
@@ -1769,11 +1788,11 @@ tl: { # no indentation
 };
 "backnaur" = {
   stripPrefix = 0;
-  sha512.run = "0582f318f6a5c9d0fd854ae468785c70aa08e9dcc853e550a619028421f18d721acca65b0a4d70d1dbaf32f69724d7d09f5d0636b41ea210024fc11db4989afa";
-  sha512.doc = "a6362db52cd9b67c6481626ba5f6ba05e837fe3ded24e3ebcac7f438c3db23bf01e2bd963a332f70357a5afb64416ba3be0dc1dd0e8bbb2cbb59b34edc3871fc";
-  sha512.source = "b94bbf29d532292e7aa22e6fd2380519a937c65e8ae81a204ea8fce724ee6c1f32dbdfb08671aa03bb39b312b48705fca399f950ac21bdfa4cb46ff65b607614";
+  sha512.run = "fd275c570f6af15571ce1ac22f37851934bbf0b0ffd2e758244acd08b03a1b7a30b46bf7c5c07a10b61ab7c42a7da0308fed2e3a3552fa47dfb7a5dee97da138";
+  sha512.doc = "ca762efc9bfe0b0f9c5d33bf28058cf2a26eda272b66446dcffce30bd2e252aa980e31d79e3955bf8b6ec117fe82314bb608b33ccbcaa3780a9d009023e0a668";
+  sha512.source = "5ad26ca2aa8f259f344776a4448bcea26db121d4cf796d341babadec208d957e77346c008717db87e936edfe8152116979f254612b52897f1643bb480109686c";
   hasRunfiles = true;
-  version = "1.1";
+  version = "2.0";
 };
 "baekmuk" = {
   stripPrefix = 0;
@@ -1977,10 +1996,10 @@ tl: { # no indentation
 };
 "beamer-rl" = {
   stripPrefix = 0;
-  sha512.run = "f912d680a5a5daaae62b4b166662f2c814b38938fb70c63d72d61aaadae0d66c09d7ccdb639cdd4c88933828a10eefbe0e21aece0857870832fd79f4ce5a4bb9";
-  sha512.doc = "c8d3d12b4ef95e4e0e1002a567518c8f5df651ca506e0c8dcfc15c4ec4272e642667accf61bd43e5dc69769e0f2a18aef17c294b9f6b525a285a92c3fb038f8c";
+  sha512.run = "f608c257eeeb1f1f3c55cd948d716d843f10a001f5e021c9bee7321435feb07dc743febdac4b715d40f9dffa1b578e413d06f80c02b7578503377a67661fa9d9";
+  sha512.doc = "b7b686b82795b6d15bd56cbf70219fe411b218e9ed22255860d16bd319022b5f4393aa1135b58004d55367208322631a408fd9c54ce0e6b97eeaee72300f6288";
   hasRunfiles = true;
-  version = "1.1";
+  version = "1.2";
 };
 "beamer-tut-pt" = {
   stripPrefix = 0;
@@ -2008,6 +2027,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "0.1";
 };
+"beamerauxtheme" = {
+  stripPrefix = 0;
+  sha512.run = "3f5585ec5b379f32d6051d604526ebb00673fab5236190226fce4bc2a4da3ed4c6a79431edd0c011bd34298d8bc2f5eb7a9dd9aa9b0bb15bfca0195222e1a37b";
+  sha512.doc = "faaf5267dea60efacd78f6ed055e1a8691729d96e3959d98ec315ef9802aa01a7193823973c488d44d21ecd845ae21bf51433acf007a34f806656fa6b3a8ecbb";
+  hasRunfiles = true;
+  version = "1.01";
+};
 "beamercolorthemeowl" = {
   stripPrefix = 0;
   sha512.run = "bf9874f0d7bbbe3f95c352d1c5e93c5e7fa3af18dd02eedee553c312ef01783420b035ac74f93eb150a99a597ff9948d978ea575963f4117d0965137446ee5fc";
@@ -2287,11 +2313,11 @@ tl: { # no indentation
   version = "1.5";
 };
 "bib2gls" = {
-  sha512.run = "c678a2ae885ccf0aabaeb0ddb21583aabbc1e5b8747929c52bc772f5efc93410710b8d510dba8d24583bc3905922a60a74e907fcbe7f178676f867553a4eee9d";
-  sha512.doc = "2b99664ffecbed65d55fc83526b7689a977b46136c03b66f461a2374e257800a1fa9ccd6676a5a3b82b784430ccb8be0bcf5e5c788ca03c2486778a4c95ac13b";
-  sha512.source = "17277a1efb65a9817c77f10321c2d320cd35e28261861c3747209e161e29d28baf21854aac0ee1a5aed130158e4c22b6fab5cba300686d725f4abe91093db193";
+  sha512.run = "d96ac64723c13e4d17780ddddcf526840796cc329358cc1672ad12aed53d64fb09a828d5c0501e398fed365193784ddcc74bb944df8a924385e63a1bdca938da";
+  sha512.doc = "892a57451f2a9f0083388a22951f04ff2610c2754e66d2e9f1e48470023e4d5e2c3c74c51dccb8a32ba80bf3398be7707a7de74102d63737d94dfe11dc0f1306";
+  sha512.source = "ebd165839e3312d13240818185a0ee9234b49d0d7ecec1714536086a9a68e8f5e92e9f35c21ca4fe633af9bae79f6f1360a349a3ec85a27e190888aa1657f631";
   hasRunfiles = true;
-  version = "1.8";
+  version = "1.9";
 };
 "bibarts" = {
   stripPrefix = 0;
@@ -2606,10 +2632,10 @@ tl: { # no indentation
 };
 "biblatex-publist" = {
   stripPrefix = 0;
-  sha512.run = "32b0f01654ef3d2fa8e6886c9ec4a4bf610e36966a64b4e063f5d86a3213bf377d1155e8895ca1ab473fefddf1811dc5043a809fecc4527c725fd784dfbc6ee3";
-  sha512.doc = "d1845dcd2df0670b26eccfa335506b9846139dd021a4fcc9af66f5abf60e454133dddcf521f202389d1f552243a00bb20b1850604af784f59f81925951c82ab3";
+  sha512.run = "9f73dd60d22adc1af2cc87c7fe3cf38b50fcc173a66cd1511a08a37938a0bcacef20ab27995ccc2cf4912d2b74948e417d0209bef93be8bcf49f51a6883778a4";
+  sha512.doc = "1899ddf6edeb2ed11417cd90957bd9567041d6c06b43a56d08d618a734d7700e5092dc1e350ed03a08e82f3b2e8759ef8fed8f8933996d1d8a5b7ed5c8becb17";
   hasRunfiles = true;
-  version = "1.15";
+  version = "1.16";
 };
 "biblatex-realauthor" = {
   stripPrefix = 0;
@@ -2791,11 +2817,11 @@ tl: { # no indentation
 };
 "bidi" = {
   stripPrefix = 0;
-  sha512.run = "664cc8cd62f355c2b8b3d0eb427c1e3723fc8abd521be371deb772c62a1f551be0c479a02f0c8a97e104c7a5fef56bbc5e466a0760cf81ed405977d50a26ef3a";
-  sha512.doc = "a622c36f779fd55f73979eeb220dc2444381c854de8dca5ab49a07cfb59101574e6783c777c7d190c1e21c0e84dbe8b8e486f859acf40cf4a3f16fb85aed12b9";
-  sha512.source = "0ddfb4470cb229fd71ae4bd459ff91959b613e72bee0e1fcc58aae256a063fe5f30b2e5927777f755a18662ed71b30ae33b67b0e20539ba16c2b7cf9193916bf";
+  sha512.run = "50655aead4161a07102e9a32aa315e65c08ac6c4c896dfaa94d7198600ac9a9801a8366925c402b13e1512baf1ae024b1a682b0b8e2e97876e1511f0383eab46";
+  sha512.doc = "90931a137dbd9fb2101664829c6aa9380b7c45ab57f116edccab3d8e01bd96ccb402ae7af4b67b742cc59a545e2468feee4013763eff8725a1cba0f69c7615d8";
+  sha512.source = "e078ced740ea5330792ee7625f20bea1096f8ac123f062365be96a1d2e95aa6cdaebb2112b8ff5e208a8f7e29443565d355e717000b81a9424119db2c6b37bf7";
   hasRunfiles = true;
-  version = "35.7";
+  version = "35.8";
 };
 "bidi-atbegshi" = {
   stripPrefix = 0;
@@ -3192,11 +3218,11 @@ tl: { # no indentation
 };
 "braids" = {
   stripPrefix = 0;
-  sha512.run = "f817617a2fd6ec5a653f33c23c599f173fd1b1141d597018fcf0675b2ff356f3daa47a53b7ffd6aa7898d771b99d9a959aeafee3cb32c94332ddd88e7d0521e5";
-  sha512.doc = "b425979b881181c3a6bb27ae22ea128b75177e6078eba284a8896fdd2ee8cdf3421ff861c42968a4a6ac4e75b0b6013cd3c39134b0246895a2f77248e7ebb812";
-  sha512.source = "11fcf2687249f4cc2f611d9b131c82c51311f993780e48b19f51a32ea3e91a198fe01d4aac0339b44227348dbe499454ac57a2ce976f6bbdeb35e839d739259e";
+  sha512.run = "bf0c0ff2b6e81b0dbbbb317a1be711e8dc9812214740048a0dea40d8d3045c3fbb996fe1369783ed906571587a5fd241e6a7ce5023c3278ee1bdda19a7411787";
+  sha512.doc = "2a96dfb2c18a89d34e4116e1fa81f48532605b625b227fb24f7a949a9e3707f1ffc02f4a20b254e963801a8f97d7f093db7b568adc3b8f4a1fce4bbb7ffb51b5";
+  sha512.source = "0a0760d9d88ba7c96d2691b0e180ed09ea9932f8170c4c112eef5eb58e112bd69e1d2362bd5ba46b852eb0d7678bf9049c9ae8e69e0b47772f8edfd2c23c5285";
   hasRunfiles = true;
-  version = "1.0";
+  version = "2.0";
 };
 "braille" = {
   stripPrefix = 0;
@@ -3220,10 +3246,10 @@ tl: { # no indentation
 };
 "brandeis-problemset" = {
   stripPrefix = 0;
-  sha512.run = "f0260601ca57ffaecd12820d69694bc1f46de977af81cc1091697758516f4d562a1d88a7b2178c2422780b63dec9181c55dd9b99c5b585e26e5cc771e5ca6c50";
-  sha512.doc = "12ea4c26b8eb5cc903c7f91f3b79168cc8cb702815a07e777a1a4e7364e293611f6c7fd41f7ff56bd5c459dea296c776c54397362b1ee660ff9a785d282b85b0";
+  sha512.run = "fc5026cefa87e1ab248d9d26466a05e11b112c75bc3908c7e6f123a1436d5f813038176e97e1ed290cc99f93dfc8d024c88c1242b9bb41689bfa0a29153db9da";
+  sha512.doc = "0f6857c1ff226d797d6e0dc96bf040e2393564121b54d5d9b1e9e35acb01b7663441e0460cd117a0b015cb768bfdf3f40df142ae93d5a0d77f9a84f31c3e45b1";
   hasRunfiles = true;
-  version = "0.5.4";
+  version = "0.5.5";
 };
 "breakcites" = {
   stripPrefix = 0;
@@ -3455,8 +3481,8 @@ tl: { # no indentation
 };
 "cabin" = {
   stripPrefix = 0;
-  sha512.run = "405caef9be5e7e4d6f90e78774526f77cd8eb9addd17883fd34b5617b7b4faf0eb54fc38c054e865c08bc30465b873dea4ea000b43d73263fee0a7c1f95f7958";
-  sha512.doc = "6c34f3bae1cbf4fdf072bd3736b1c4ff754ab5550c933d466a00e68c33a6cc39df5673b1b6d0926e62f1f602f44e91d844ba114058080c956b4b4649cda33a95";
+  sha512.run = "886897d9ec75033f671b9229aa4be59191ea0d68585d3ddc818fea41f8b7732fd54db79f29ac7ac0977d49dd43b05a30c09def0089978ff2eb8703745edf2e04";
+  sha512.doc = "38bb0178aa48476963bae49428578bfa129c560f55f918cc55bb50f7e5f69722b52d4fc3e0d604105e6820504df7c1d987fa6151e84889a3356d5857c8f55d11";
   hasRunfiles = true;
 };
 "cachepic" = {
@@ -3799,6 +3825,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "3.22";
 };
+"centeredline" = {
+  stripPrefix = 0;
+  sha512.run = "7b1359bd93853830d85fd84c9132d997c1384211c504999f4bc819cd6fe85effbe9f0fba64cc502419484cea3cacedf02beae22052bd10a7a7dbad3f97583731";
+  sha512.doc = "237af456a51f539d02d96bc1c2bfd1fde1328cb270985b50a0ee9760f4b6f3675610ca088af135a86f07c02a0cd84c651118726915a0a01546468030acd596f3";
+  hasRunfiles = true;
+  version = "1.1";
+};
 "cesenaexam" = {
   stripPrefix = 0;
   sha512.run = "780962e24e1dc4c6c385c18a6c95b8864b1930b2bc684d9a556a1d6579a2a8d06ec0df3fdb085c3ae8115dc72d06e376ed8ea6f6d801af07dfcbf133c9cb9c67";
@@ -3839,10 +3872,10 @@ tl: { # no indentation
 };
 "changelog" = {
   stripPrefix = 0;
-  sha512.run = "736b0838cc3d32b08b4d3dfdd06258619067ae2acb4696c9826fe90a424083ac0b39a5e601fffe505dfa42690fea1f540788767e331b27f04e359487593f85fc";
-  sha512.doc = "f97d54e4e14a877b56b4a3c5274b0d4bca3b1424ce33832528e6341833892a996630929eabe347c37ca383a6249884d49350cfd7a4116f44ec8ece6cb97ad459";
+  sha512.run = "ee7633f71f0d6a17a0c4058f289f49b3ad0001c69e7849150ad2c71b268e14dff71dcf040ce2ddbc1fab1804f092a2e94be2b8dacaa1b85e8eafb15125816d56";
+  sha512.doc = "bcd58fdddfb9d0af5d1985912339017c7d5ea3c2e9c517d949187f3ebb31b0474a400ad5639c42fd8ab9b519868350e3587550c1121488f8edb67c1bc51fcae6";
   hasRunfiles = true;
-  version = "1.0.0";
+  version = "2.0.0";
 };
 "changepage" = {
   stripPrefix = 0;
@@ -3954,10 +3987,10 @@ tl: { # no indentation
 };
 "chemfig" = {
   stripPrefix = 0;
-  sha512.run = "aa7ba279fbaa58306a35a23fb511b73a85c92c081a6479bce8056904b9dc72bea24da28870a9dc18dcad273d00349aa45fd5fc55788f5e23519c15696924d354";
-  sha512.doc = "165f4beb96992c9ac70ddad763926dd89a20739233e5b9db52a0c736f2c718bee49de83fd25d1b0acb0c6b69bdb506063ca6ffe3c63c4608a4096c8c6f546f51";
+  sha512.run = "66044f400cf319f794d887e9d6355fe57d3b18f4369529cdcee6e4485afb20e956c3d18fd2c2ff005971de38293eef52e7c8796ff5d96a2d61c6362690d37a1b";
+  sha512.doc = "875e95a356dfc46c88a3aa61eaec6d798e9abb6c8a8a437c4762d576c4e738c06d882a386449bbce2854a08bdb2deecb1d7a9747eaf31c31d001698cfbf181e5";
   hasRunfiles = true;
-  version = "1.34";
+  version = "1.4";
 };
 "chemformula" = {
   stripPrefix = 0;
@@ -4133,6 +4166,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.1";
 };
+"chordbox" = {
+  stripPrefix = 0;
+  sha512.run = "0e07cae95a8ee5f040b4df4d94f996f772f0780bbe47c77db891fbf44b08f20e28ba8442dee3e981a052b0ccebb0d630e0f0917eb7c65a490c844a65f3b2e3f4";
+  sha512.doc = "0826513579953ea80047d596b6c577e4b6f00fcdddb7a06bdc953bccd72e09ec2fd9123995c1e04260ad880bc860454abd283885817a9eb359ec7cb5beba3cc5";
+  hasRunfiles = true;
+  version = "1.0";
+};
 "chronology" = {
   stripPrefix = 0;
   sha512.run = "6fca0b31511366c1e39f6518bf5c6e10bfb503a8a901d9e1167866a40e2fbb9d2a6e109f48e146bbaaa2c017ac96e82196a5f49a91c6c9f52eee2633fd5c0737";
@@ -4353,8 +4393,8 @@ tl: { # no indentation
 };
 "clrscode" = {
   stripPrefix = 0;
-  sha512.run = "e6d3b7069ed1cd834a9c83384b2ea4c42640686bac26c6a28ddcd7ac3c68f0e7f1bbeadd3b5ae610ffe4e4ad2885e00a3f7e7bf625ce6661bf1a0b46f937369e";
-  sha512.doc = "4e82f4f113b9a3b497ccc7f211d4b0ee65fefd93d65b2ea6d19201b05ab9c10186fc862a1aa6d712f10790d1b33b2155e6000552435cad7b708af0e7f7d3a45e";
+  sha512.run = "1e3febfefab49e6b78982680b75b65185bd95a9ec958f1d1041390d33f66f6bb5fd6770b4eee47628d03179bbec62f200c668ef6763c4b4dd1f774b7228ae54e";
+  sha512.doc = "9f4cf127850a7bc47e467dd2febbf8761961c4bb918e4cea63990ba3bb3bbc1059282038820cb53de60b44e2ea478ed4cae8d6dad05602376116fcfc898b6e10";
   hasRunfiles = true;
   version = "1.7";
 };
@@ -4372,10 +4412,10 @@ tl: { # no indentation
   hasRunfiles = true;
 };
 "cluttex" = {
-  sha512.run = "55658b1a3d8056a5fce19ab229c677aa518cc6a45325f2260795ea1deace3c078f9a1314015f7193d65d1dc4200affe25ddcaf4b42c692625077e7588a5b51c5";
-  sha512.doc = "585a25b8b9daf71dc86cd8fcc3f4d8441d00b11a52256b66d8a964a221a65b3c77cf2d77f6ce9d3150f4d9fb5daeb922c7886705b3110c83f427f8e29952c627";
+  sha512.run = "8363e6529dae0ec0b81c20180160bb1f794568520d68cd30f2287a6a5a4a22ddfb351ca0ede17c725ebac833d686f978e685921f6b8ac90316727d05b70801e8";
+  sha512.doc = "5d49da59c17079981b59d820f60b658e36be0d3c1e57a29551ecdc3ec5d5948b0ee7b29c9a1eee44767cd858169e36b5e66a752359bf6fcb2a0c0e28ca15584f";
   hasRunfiles = true;
-  version = "0.2";
+  version = "0.3";
 };
 "cm" = {
   stripPrefix = 0;
@@ -5421,6 +5461,7 @@ tl: { # no indentation
   deps."impatient-cn" = tl."impatient-cn";
   deps."latex-notes-zh-cn" = tl."latex-notes-zh-cn";
   deps."lshort-chinese" = tl."lshort-chinese";
+  deps."nanicolle" = tl."nanicolle";
   deps."njurepo" = tl."njurepo";
   deps."pgfornament-han" = tl."pgfornament-han";
   deps."texlive-zh-cn" = tl."texlive-zh-cn";
@@ -5434,7 +5475,7 @@ tl: { # no indentation
   deps."zhmetrics-uptex" = tl."zhmetrics-uptex";
   deps."zhnumber" = tl."zhnumber";
   deps."zhspacing" = tl."zhspacing";
-  sha512.run = "2edd42129fdc486d28456713288370389a0c11fba2516fa2a4b7c9add8f041f8fcde94fb76dc9629c093231c7fe24cfca8565bc69a157762ec7b374e4a3a38e2";
+  sha512.run = "fa19508a88844191ac410af63bdfbf95ac75231c3e7564aa0c2d54bb1b474b1d769a61c96abf01a11757ce002ae4cdc4c757cbd28414f6a182ffedcb13afb6bf";
 };
 "collection-langcjk" = {
   stripPrefix = 0;
@@ -5585,13 +5626,14 @@ tl: { # no indentation
   deps."tex-overview" = tl."tex-overview";
   deps."tex-refs" = tl."tex-refs";
   deps."texbytopic" = tl."texbytopic";
+  deps."texonly" = tl."texonly";
   deps."titlepages" = tl."titlepages";
   deps."tlc2" = tl."tlc2";
   deps."undergradmath" = tl."undergradmath";
   deps."visualfaq" = tl."visualfaq";
   deps."webguide" = tl."webguide";
   deps."xetexref" = tl."xetexref";
-  sha512.run = "5868e62eb298f954686681821270093c7de86660a9b9ababeb1286bb2701f1cf9e1e06aa7d51d2e259490a8e9c2dd32966a536ec02f8da4e9aa2cbe8cbc93eca";
+  sha512.run = "a0f220fa23e8601cbf70fa29f6a3e3232f6b1acdf85f7cbdd40fb5ab269db4e4e3c0958ba870934813c680341d5f78d91f2297596e2158a49c032b48a7a3bb9b";
 };
 "collection-langeuropean" = {
   stripPrefix = 0;
@@ -5666,6 +5708,7 @@ tl: { # no indentation
   stripPrefix = 0;
   deps."collection-basic" = tl."collection-basic";
   deps."aeguill" = tl."aeguill";
+  deps."apprendre-a-programmer-en-tex" = tl."apprendre-a-programmer-en-tex";
   deps."apprends-latex" = tl."apprends-latex";
   deps."babel-basque" = tl."babel-basque";
   deps."babel-french" = tl."babel-french";
@@ -5699,7 +5742,7 @@ tl: { # no indentation
   deps."translation-tabbing-fr" = tl."translation-tabbing-fr";
   deps."variations" = tl."variations";
   deps."visualtikz" = tl."visualtikz";
-  sha512.run = "15bfaf8f5e8dd6c935f5ac57a766fa82b5d545d5029c9ea87904ef25a3e883a21679550ac354cdcf27090e3f2b35b4673db13c980fe91c682cd200788154ecd3";
+  sha512.run = "90f3433c220a750c2759b8823333d766c2a816362517fafca988874863718affe809a697e5570b5e58558d3a71bc81b414b0fbcb2d243c9baddd33f238b3f7f5";
 };
 "collection-langgerman" = {
   stripPrefix = 0;
@@ -5919,6 +5962,7 @@ tl: { # no indentation
   deps."lshort-vietnamese" = tl."lshort-vietnamese";
   deps."ntheorem-vn" = tl."ntheorem-vn";
   deps."padauk" = tl."padauk";
+  deps."quran-ur" = tl."quran-ur";
   deps."sanskrit" = tl."sanskrit";
   deps."sanskrit-t1" = tl."sanskrit-t1";
   deps."thaienum" = tl."thaienum";
@@ -5928,7 +5972,7 @@ tl: { # no indentation
   deps."wnri" = tl."wnri";
   deps."wnri-latex" = tl."wnri-latex";
   deps."xetex-devanagari" = tl."xetex-devanagari";
-  sha512.run = "3edad4496a8e0275054009c0059c7b1633ffde1bb46b2923aa698e4ac022f1ba7d1781c5fe36aa2d8f4f5c3418d1ff18f3bbb3a41c2e6c9b0f599489d3229406";
+  sha512.run = "59d1d129529c8ba7d3fbe49d1bff671489d7a740a4420726337b0226f4ce73b0723d6cd8a393a8a3ce8543f5de2026d0f62c12f2703b2efc38337a4200ddb25a";
 };
 "collection-langpolish" = {
   stripPrefix = 0;
@@ -6084,6 +6128,7 @@ tl: { # no indentation
   deps."beamer2thesis" = tl."beamer2thesis";
   deps."beamer-rl" = tl."beamer-rl";
   deps."beameraudience" = tl."beameraudience";
+  deps."beamerauxtheme" = tl."beamerauxtheme";
   deps."beamercolorthemeowl" = tl."beamercolorthemeowl";
   deps."beamerdarkthemes" = tl."beamerdarkthemes";
   deps."beamerposter" = tl."beamerposter";
@@ -6163,6 +6208,7 @@ tl: { # no indentation
   deps."cellprops" = tl."cellprops";
   deps."cellspace" = tl."cellspace";
   deps."censor" = tl."censor";
+  deps."centeredline" = tl."centeredline";
   deps."changebar" = tl."changebar";
   deps."changelayout" = tl."changelayout";
   deps."changelog" = tl."changelog";
@@ -6981,6 +7027,7 @@ tl: { # no indentation
   deps."roundbox" = tl."roundbox";
   deps."rterface" = tl."rterface";
   deps."rtkinenc" = tl."rtkinenc";
+  deps."rulerbox" = tl."rulerbox";
   deps."rulercompass" = tl."rulercompass";
   deps."rvwrite" = tl."rvwrite";
   deps."sanitize-umlaut" = tl."sanitize-umlaut";
@@ -7266,7 +7313,7 @@ tl: { # no indentation
   deps."ziffer" = tl."ziffer";
   deps."zwgetfdate" = tl."zwgetfdate";
   deps."zwpagelayout" = tl."zwpagelayout";
-  sha512.run = "df863cc7d14427052f7c2c5d99eaf9410d5b1b3a7132db71054ff35d631385eaef9f91b3bed676f9df1b7bbdb3a38847f20f9be46dc925bf3bdbf53ad1bfbb35";
+  sha512.run = "76f6000c90453936d635f06559830193e66fdaf31c24c5466e92405d2f6498a48466b0b5960fa6534e99d33c0f68a978eb3b714932aad12bac9daa1bcbbf7212";
 };
 "collection-latexrecommended" = {
   stripPrefix = 0;
@@ -7339,6 +7386,7 @@ tl: { # no indentation
 "collection-luatex" = {
   stripPrefix = 0;
   deps."collection-basic" = tl."collection-basic";
+  deps."addliga" = tl."addliga";
   deps."auto-pst-pdf-lua" = tl."auto-pst-pdf-lua";
   deps."bezierplot" = tl."bezierplot";
   deps."checkcites" = tl."checkcites";
@@ -7378,7 +7426,7 @@ tl: { # no indentation
   deps."selnolig" = tl."selnolig";
   deps."spelling" = tl."spelling";
   deps."typewriter" = tl."typewriter";
-  sha512.run = "761303b0b08067d628289ae8eda5bd71ac0f7abd28c7ded3cf6b44708c8ce46047198fae71f7c73401deceb87dc6b9c3817a14a52d66ec1f335468bdcb7bd6a0";
+  sha512.run = "cd7c06adb4b842a591436c8ab3a24d7d599ac589be4e9d7411e5c50ade3e27dc17def6029eba7a6ac067e713080d3f44e9f1049ad6914fc0ede834d9fc1f3d95";
 };
 "collection-mathscience" = {
   stripPrefix = 0;
@@ -7496,6 +7544,7 @@ tl: { # no indentation
   deps."mhchem" = tl."mhchem";
   deps."mhequ" = tl."mhequ";
   deps."miller" = tl."miller";
+  deps."mismath" = tl."mismath";
   deps."multiobjective" = tl."multiobjective";
   deps."mychemistry" = tl."mychemistry";
   deps."natded" = tl."natded";
@@ -7513,6 +7562,7 @@ tl: { # no indentation
   deps."polexpr" = tl."polexpr";
   deps."prftree" = tl."prftree";
   deps."proba" = tl."proba";
+  deps."proof-at-the-end" = tl."proof-at-the-end";
   deps."prooftrees" = tl."prooftrees";
   deps."pseudocode" = tl."pseudocode";
   deps."pythonhighlight" = tl."pythonhighlight";
@@ -7566,7 +7616,7 @@ tl: { # no indentation
   deps."yhmath" = tl."yhmath";
   deps."youngtab" = tl."youngtab";
   deps."ytableau" = tl."ytableau";
-  sha512.run = "75ead576104ca5b4a78cef0ddb102e38d361ef6364a720da56b5215c2a8a569cdd7c7f74ca815660b1545359302d7b2a2b666ba785c13cb78be801736d6fdd22";
+  sha512.run = "2ba6692013776911c6cb140174090e103dd9b9277df813f0d526d3647fa936b6592cb498d43ea3ca3ea6b52b0894410e26a5a185a7cd62c2656b251c656e2ce8";
 };
 "collection-metapost" = {
   stripPrefix = 0;
@@ -7624,6 +7674,7 @@ tl: { # no indentation
   deps."autosp" = tl."autosp";
   deps."bagpipe" = tl."bagpipe";
   deps."chordbars" = tl."chordbars";
+  deps."chordbox" = tl."chordbox";
   deps."figbas" = tl."figbas";
   deps."gchords" = tl."gchords";
   deps."gregoriotex" = tl."gregoriotex";
@@ -7649,7 +7700,7 @@ tl: { # no indentation
   deps."songbook" = tl."songbook";
   deps."songs" = tl."songs";
   deps."xpiano" = tl."xpiano";
-  sha512.run = "db1c3f50a9f4e4dbb6c3a0696127a60a8ea765c3d68b400d9be0aab895ce7e255718c040880773dbadbc127d4c2e11367819e0105ceef31226b825e4c529d797";
+  sha512.run = "79de42f416ef2ef1f3a67f125be4a040fcd037a7f11fd63ec3c86e63b7dfd12f943e45405c4ab7d343b6732f3e07bd74c5939df04d297ba44bea3eae91448d0a";
 };
 "collection-pictures" = {
   stripPrefix = 0;
@@ -7750,6 +7801,7 @@ tl: { # no indentation
   deps."pgfgantt" = tl."pgfgantt";
   deps."pgfkeyx" = tl."pgfkeyx";
   deps."pgfmolbio" = tl."pgfmolbio";
+  deps."pgfmorepages" = tl."pgfmorepages";
   deps."pgfopts" = tl."pgfopts";
   deps."pgfornament" = tl."pgfornament";
   deps."pgfplots" = tl."pgfplots";
@@ -7843,7 +7895,7 @@ tl: { # no indentation
   deps."visualpstricks" = tl."visualpstricks";
   deps."xpicture" = tl."xpicture";
   deps."xypic" = tl."xypic";
-  sha512.run = "96ce09797fd1a6cb5f4f607a38de6678d863d3b4986e894d89a1e9966fd20d813737b606000eac14441474616948e604ef88fc67942f6a98fdb1c2d0bb55ff39";
+  sha512.run = "f6131108287178f2900e35b632319f81e6e78c25676d0cfb8b2ff303f1d99d2399b4a0891c1d42eabaf91d43a932f1cee98dc71adab6492bd88128bc60c2a420";
 };
 "collection-plaingeneric" = {
   stripPrefix = 0;
@@ -8086,6 +8138,7 @@ tl: { # no indentation
   deps."asaetr" = tl."asaetr";
   deps."ascelike" = tl."ascelike";
   deps."asmeconf" = tl."asmeconf";
+  deps."asmejour" = tl."asmejour";
   deps."aucklandthesis" = tl."aucklandthesis";
   deps."bangorcsthesis" = tl."bangorcsthesis";
   deps."bangorexam" = tl."bangorexam";
@@ -8168,6 +8221,7 @@ tl: { # no indentation
   deps."matc3mem" = tl."matc3mem";
   deps."mcmthesis" = tl."mcmthesis";
   deps."mentis" = tl."mentis";
+  deps."mlacls" = tl."mlacls";
   deps."mnras" = tl."mnras";
   deps."modeles-factures-belges-assocs" = tl."modeles-factures-belges-assocs";
   deps."msu-thesis" = tl."msu-thesis";
@@ -8196,6 +8250,7 @@ tl: { # no indentation
   deps."pracjourn" = tl."pracjourn";
   deps."procIAGssymp" = tl."procIAGssymp";
   deps."proposal" = tl."proposal";
+  deps."prtec" = tl."prtec";
   deps."ptptex" = tl."ptptex";
   deps."resphilosophica" = tl."resphilosophica";
   deps."resumecls" = tl."resumecls";
@@ -8273,7 +8328,7 @@ tl: { # no indentation
   deps."wsemclassic" = tl."wsemclassic";
   deps."yathesis" = tl."yathesis";
   deps."york-thesis" = tl."york-thesis";
-  sha512.run = "6344ab37922ee44639a4694fd07cc6354a77ab4f5c10a21141beb68b747a6ca6160431685ca0a3e60a40d5c05a08abb6a123108644afb1ec586aa49391acc81d";
+  sha512.run = "a4a724bb427117253809e1e9115a304c95a8437e0c7d03b27df70ab0574914b5e0fc812d0949bf2bef46d685de880952a0b00b54c266425a86ad56fe7a974666";
 };
 "collection-texworks" = {
   stripPrefix = 0;
@@ -9192,7 +9247,7 @@ tl: { # no indentation
   deps."tex-ini-files" = tl."tex-ini-files";
   deps."luatex" = tl."luatex";
   deps."luatex85" = tl."luatex85";
-  sha512.run = "65e665a61c075680b29e653f1348c04e44a91ccc9cd0a63050cb2351639b9a91e49b068f9ad940e95995c56f21ce3510312a6ade8c6d1d81abf225b3a7e16e73";
+  sha512.run = "90023501aa0187ae8701d9b8ee27e5990ba00685b68acef563d9c605293f1664a7ec6be6d9e88c14e264d9d5c808e7f9be10890180d1f08599c4cd7a75128487";
   hasRunfiles = true;
 };
 "csquotes" = {
@@ -9229,10 +9284,10 @@ tl: { # no indentation
 };
 "csvsimple" = {
   stripPrefix = 0;
-  sha512.run = "4e8ed7a49670ffc9016d014b48c69268c90bc4f4bb642c59582096031fcbfe8cf013c3a5823d9efc94b79842a2c8d3913f1a8362bfa6b5e0b995ff31157cca62";
-  sha512.doc = "ce8bdada50f3c0c02b1003daa5b350ed02a310771956df044427ad19987ea19881db5a9de332fa315e7c534e087f8eca88f7e34ed51670e2d51e3e65c1f3e365";
+  sha512.run = "c071fb93d269e27c7059919213a858d82bb5fc381d8a9a0faf82ad0b05eaac808dbfc19c30c8530a98582f3179a01774de78b0f290a15d4ef79e06eef0a9aba8";
+  sha512.doc = "da691d9d44e1624ccab48e5979ae9ecb8697387a19280602c28467c8f2aefbafc494067217836a09a6ba1a653c8fd3a7903e3607ca56922ebf47870bea49c583";
   hasRunfiles = true;
-  version = "1.20";
+  version = "1.21";
 };
 "ctable" = {
   stripPrefix = 0;
@@ -9263,10 +9318,10 @@ tl: { # no indentation
   version = "1.0";
 };
 "ctanbib" = {
-  sha512.run = "57e975ce670d97fdc06ce2656a8ed2cd9d1c40c1f5e0a8466d8cc9d092f90d826f3aa03c9a48ade857a4e6269161862a6b7bdca81d298b77234c2a355dfab12a";
-  sha512.doc = "2ebcc68b3194015ae5a3f4b17955614eb1a87b2351a1880d38995ad4abcd62aecabfed3d14e818b728a8504ff55839023f749bf3e6b2a6b815eba5ec86aa431d";
+  sha512.run = "2c1d7db662cf674cc2a3554550857c05294fe1bf6fa772b9be185ee2780cbee3f6369c0c8b5041a5fd2247c4e73e44732044e62e8a9ffe814c7d50683ba9ad59";
+  sha512.doc = "f6295d3ab3a466e911878c7d44b4d2dee532fdd735297ad6142704f9d094826d80f0184827e2e4a459a82d6197a434175d4f6b49661503edf183cf9ede3061c6";
   hasRunfiles = true;
-  version = "0.1b";
+  version = "0.1c";
 };
 "ctanify" = {
   sha512.run = "6774b151bb0fb052d41d8447c7e8d378d7f31b0a5aea5f2f00b93669b8c2f629f479ae21d40480fd62f468d866cbe0c6f0dedd8a0248f8d83cd1039131849439";
@@ -10727,8 +10782,8 @@ tl: { # no indentation
 };
 "ebgaramond" = {
   stripPrefix = 0;
-  sha512.run = "7766eba4e4fb9f741ff279b52260eca456317e9cae26b73a6da0458a6a39de1988e89415fc59066e42f5c67796db51750e4eede7fc752c80ba5d405120a25d28";
-  sha512.doc = "d2736b786a68657dadc3e422c2c2e7ecf51f079a77e0b8ddbc262c2387e56d36fb49d80ec14c154002099346db147ece1b6588795c6cfada0c0cb92b88f66ce8";
+  sha512.run = "9a3355591032ad33dd0b79e8a08ef53f68b33376d309a8a9ea5a4147d61e18acebd4e5b5e327a809ec0e4a124f1ee4ddd03b545e1cbdb725031651932707daa9";
+  sha512.doc = "a61b2be15161cc90607005048f7433c117841525d79daa80685bdbde48a2fea6acbdbb084d9a2b6862528d7a886493244edf31319ad03bcd8a401d69b6ca8e5a";
   hasRunfiles = true;
 };
 "ebgaramond-maths" = {
@@ -11006,10 +11061,10 @@ tl: { # no indentation
 };
 "elegantbook" = {
   stripPrefix = 0;
-  sha512.run = "971a438a0f48b1efef10363caf54e29f00aa2320e9bfb3774d1464700ece7bca9241e324d0ce5650f2b18e75e2866d2ba3c01c2345454057effea8c48de74796";
-  sha512.doc = "ac768ada42edd6cf61d54a8b71f23b3de9978292e18d791c4cf7c0e51420c2a14787e4bd9cd9f02faa6a887e06a017bdebc6e1f84abf73f27ada6ca5d667574b";
+  sha512.run = "5a5e3c4b9bce282c8d49ba60a274d78f6f99f3c70550e70d8546931620796376e56b3043ee6bd16df31ddcfb3184994ee2b41a8b07faf839ff6a1a2ce8c1d58e";
+  sha512.doc = "3e8f4c19f3b966e5039e04652df280c47a09b06c2636b598d4c240cb9ee9c8ed9c303a866a5e523ffeae6cb151de5b1d483b84ed28dd13091c41a48e507d133a";
   hasRunfiles = true;
-  version = "3.06";
+  version = "3.07";
 };
 "elegantnote" = {
   stripPrefix = 0;
@@ -11188,11 +11243,11 @@ tl: { # no indentation
 };
 "endfloat" = {
   stripPrefix = 0;
-  sha512.run = "c10add8924cd4e401f1133c08c0fb60ce7d019a19447a9148b67f9ed16bf6c506d88642864bf8c071cde9150b31f5859b8c1c6597df55860d0bef3e908bc2d06";
-  sha512.doc = "7ef017f96645fc3cea996f6c7815ba359d3a2c6d12b1d8785cbbbe259352001a9c06d937c0c672a513a4b77d0fd18673e2c0fd0a25e1ab37f8eebdfa1f259777";
-  sha512.source = "4dfdd2b3991c462c083cb3211dfbc50eda62a2158d1df6edafec57fef69cde5017337c90fbe531966f5a4f07fd4437069cc4d8267be3636e13eaffbcac65a159";
+  sha512.run = "2bc564cb0ad7b9bd53af9304f378b6d0cdd9aa32564f2bbb39abcf0d942c4e18015b7181d4be5e873bcdf4e8f971d65678fdbcfb544c005ad012b378eb6e1351";
+  sha512.doc = "39a1cfa84a2cbe5ff1b59fd9c5fa6a19cb1d3aafac6d1fbb111f117892e34142f6a21ce7808238608ac0602d905cfff6235a78762a0d510dbc436c881baf59f9";
+  sha512.source = "551afda371c0d4a6e71299cac919857eaaed3ee8891f96083cd76fb33ededfaa3daa814593efbc9e7e8dbd4e7d257945972df547d7c24665e760960eccea07c9";
   hasRunfiles = true;
-  version = "2.6";
+  version = "2.7";
 };
 "endheads" = {
   stripPrefix = 0;
@@ -11847,11 +11902,11 @@ tl: { # no indentation
 };
 "exframe" = {
   stripPrefix = 0;
-  sha512.run = "0f868d1960e1d0acbeab1168f45f31662e1660b39c289978e3e69b6d238b7ad499c78441b612521b6d0527ca50c7b73592c0f768b6c9ea9919c308e1adad79a7";
-  sha512.doc = "caeca0fd0d447b1564a3240b08fc289a05caa8a763c2b4a9ca07ce473fab6bd9317836aadee241444b84523fa5562792deb43ec0944e9bc272e5a385d48d038d";
-  sha512.source = "3ce211413d5cfb2d0cd11d75ceeccf58c7e0d5b658ca406f6a125e34c3bb27f9f2072385fdfa93e47b405154f3605772d9a5d57ee387ae062eda5afb8cb3cb39";
+  sha512.run = "736d9932d6068cb55462ef55755d2c06cbc35ef36cfd7cb610c85598b34b452ab491e55f7c741db6a0f38c44d28cce6189423e70efeb59ac2c9ec5b45d931bb5";
+  sha512.doc = "32b4c41b3618413747f46e37ee8059b30db2d86031cd27fb46b036ab92c4129d8671b9b0abaa8c44bd57d1c83df81818d0c0c26e63ef33035e734e753d94615a";
+  sha512.source = "3ca489264ccc3bf0b55fb054f6816b3678eb30aa393fbb90bce35bc5bcbb8e1c07ff0c560e4cb13aec972cafe9268ab3cfcef058fd9194cde8894526a775cedf";
   hasRunfiles = true;
-  version = "3.1";
+  version = "3.2";
 };
 "exp-testopt" = {
   stripPrefix = 0;
@@ -12144,11 +12199,11 @@ tl: { # no indentation
 };
 "fcolumn" = {
   stripPrefix = 0;
-  sha512.run = "f8314ad8dba1fee7dbede4089861cc31fcf71b32a817ac0cdbd6fa4eb2f7bc0a4ac11abc446efb3fb0639ee32b1d00eb366ffe0536c6aa584a206b79c2844789";
-  sha512.doc = "38b5db5259b942226fb509c7b6832d11d530e74de3a83ac84402c6acf5a862ea945992c3659237b1f3a7ac76a8d989153673ac85a1d1461c5fcfeb133ca8871b";
-  sha512.source = "0bf0fe6d70e92f04adcc3302d4d09c677ef6899bd4f0979dbe1ecff33caa3c2721d65a4d2217a3f1376f5dc101da76347ad9c1dcae882e309fa38e61c02e74d9";
+  sha512.run = "13128f25e12c914bf25c45c87a75bad814eab519059c8a478162cd4fc678972ed8e24800042e87866197174044eaf9f90d3cd3a8eca62f33400e3fd2294922c8";
+  sha512.doc = "ae0645744e26bbf1a940ba1339256b7d718f4df819ad04f5f52301a26d445cbce4a1ae4bfa2fe6d13bb81ed31e94839d87a251a7429305d396a56ea113df37bb";
+  sha512.source = "47b78b21332aeba11b08ed6f4eaf781b182c224450b508a48a80ca7f93ffb43c4cc818739d3793ca16674b29fbfeeed320247170c63a4aa321f6054610fe782b";
   hasRunfiles = true;
-  version = "1.1.1";
+  version = "1.2";
 };
 "fdsymbol" = {
   stripPrefix = 0;
@@ -12321,11 +12376,11 @@ tl: { # no indentation
 };
 "filecontentsdef" = {
   stripPrefix = 0;
-  sha512.run = "31e1274a39ab665259e6e06c0dd10c88dae547d6e7c17b68711a75d1a42fb8050fbf40f152d80c5670e55b27a94c3b8f2f344951d4b9ffea0b4bdc56422c6b13";
-  sha512.doc = "3ec7cf9fcb59c7650c673c7bdce26270f6cb95b38ca4e3dc8bd0575c433ef32cbade03e90a87f9d1b18d2fabfa9e2d8513d33574f7738894e7b237f51836a333";
-  sha512.source = "4a70fa5c4295b7635923b9b0fce87484624139b70e31f000e720c049dc980064ab41561eb7e95306321bff60b3e136bee972dc1884d41b9bc0db714b6d5a75f7";
+  sha512.run = "e0fa23f45b6dec1dfeb0dc6c8fe53bb2ceaf7e68bf2ffcd8f09134d294bcb8714375f6f488d906d7e0fe72e285f1d0e7f7428456093c9da32dbef747564e658d";
+  sha512.doc = "5b7412d379dc9d9e93dbbbe29f967ad32cf16af2d07a551627c8175068eff8777f53d717f789d6b48f8ca9231d4a73aac2cf44a632415860a56ac1b203041de6";
+  sha512.source = "e3707ed6f5351189ca89b40f415055ea53db53811d12d6b09a83e7f63e26821cc4aa348aa289d4b876df7a1fa896f30d64e50b2860adf159e19c3b33bbcb0dd5";
   hasRunfiles = true;
-  version = "1.2";
+  version = "1.4";
 };
 "filedate" = {
   stripPrefix = 0;
@@ -12386,8 +12441,8 @@ tl: { # no indentation
 };
 "fira" = {
   stripPrefix = 0;
-  sha512.run = "30bc917890af98c6f9324b53bfab8872abeabea7ac321bee6e5d560abfb77ab9ecaf188e4ef9896417387e496b866db4a7b358d25ea876a473f10edc5bbcf818";
-  sha512.doc = "566d11feaef31378e611e4495af042bf76dc7bd651838c2a053d656697829be16336a2098c1b88b8d3120da04ff6c4e75e1c8db0ec3c7a93df5e048e1eedd746";
+  sha512.run = "c04be671b302cd8ffc8b204d87b8487c22a36e6c0c71a15ac1c385218ed89a7209aa9780702da218b8753adce213a21b9d80f78d69878561352ffb76993dab14";
+  sha512.doc = "c3645e800edafef5809a18a7ba0b6a3fb5828ef114356b12e28e574ca2dba707b5ab6b785d0723901b8967d1d919ec52b725d1595646a6a533d68b760f1c8c36";
   hasRunfiles = true;
   version = "4.3";
 };
@@ -12776,8 +12831,8 @@ tl: { # no indentation
   hasRunfiles = true;
 };
 "fontools" = {
-  sha512.run = "dfac8a1fbbdd130ec176c5517a94583c250021c2f6f9f2e04dfc4424e7b69185fc8818118e69d3d9e738748039a62b467f3ca506ab89b25f34f4de463dd4ed91";
-  sha512.doc = "a2cb863d13f30ba1d479642e08c700be94c36afec29c94b01ff5e83854ee873d4ad9b87ae931ee8c4c0f7b23988dd909059c67948e1cf4ca428a41d6d3889645";
+  sha512.run = "31ef50b7604cc119df5fb29f3e3409b29b1ff3b38b34d98b4cbb046b6333d40c6248b03f0baff4ade932d5834ea08a3bfc69d6b6b6378c16fd54bb871431cc6b";
+  sha512.doc = "472d4f94929cfdf3ed1023911949413df69df92ef4505c7c6a6c4f676dc04561137640c9922c7d4e9b9308af6e0668a21144b991efb6481918276db9318f00b1";
   hasRunfiles = true;
 };
 "fonts-churchslavonic" = {
@@ -13048,11 +13103,11 @@ tl: { # no indentation
 };
 "frenchmath" = {
   stripPrefix = 0;
-  sha512.run = "fd167bea0b19d90a96a0f212921f0b81a070b16ef349049ca6e8f28cb1638b8d252c1a543aa4302dd20a47283845732670ea7b02d56fcdec2f188e89861306b6";
-  sha512.doc = "74b19f92565eba1b4171b09325ebb16e79d2bc8b8d74838465f74e18afc1bc8eb1f93e515a862fe0b7eb168995cb54acb15f62405f7ee778b1558733e542be54";
-  sha512.source = "fa9b05fb0899f63909066cced97340f85b94f7234c7b5fffe478b257d6802234bc3014400ea3b4706abccca5e4e58cf54dc5da2f3adc85e3a5cfb94fd0d576e2";
+  sha512.run = "cedee18748aaa2ca5384d3f4953f850a54be531bc716fca45ae5f2c7ee55f1e5159a5824e4d60bde8e96d7fb5384496c59dccd91de7c32ceae9e8c3ce5164ec7";
+  sha512.doc = "861760fc8db9f85b2e435bed99ba87f39c82760613f1a337c293cdaccf04248d2cbf6200b7d70ab93e29fd69304fd38f374a9012caa0f74bfe20b898139e7dd2";
+  sha512.source = "9743566e03820e0dcc688ad795027390dc22dde69af989d756242b9f490af5d94bed34eed9249bb08646acbc7ea3ed86bbe7bd0fe9d7cde98fc3077ec863944b";
   hasRunfiles = true;
-  version = "1.0";
+  version = "1.2";
 };
 "frletter" = {
   stripPrefix = 0;
@@ -13623,11 +13678,11 @@ tl: { # no indentation
 };
 "glossaries-extra" = {
   stripPrefix = 0;
-  sha512.run = "994f09d8180aa08ef3eeac817763a99183a78eafb22b2dbea037bb7315c9e8aba96db9882dd47e402eb97c10186fade6da56ad7ce9e908e204e96aee57628d41";
-  sha512.doc = "207110ae8b38683b14d04e36cb00ac02d1b604863d0a675a10452709e8084d303190119344064df71d5652c44124708acc3110f07071fbf02829ff70e9055c95";
-  sha512.source = "25afcc81509516d843614a30bb29cec7370e842f8f6a1b236452cb5cd68b56cb541e16d2f887fc5613afb6e185081c6d0beab52d1978597613a62b710d9c2e58";
+  sha512.run = "419da7c981304d369dbb6dd342bc5315d84fe248793df725e454841b25ce2b5d2204e76e84539bc4bd71025115b9369944cfd8d879a02a5a63fb3cca11d0c977";
+  sha512.doc = "e2244e01f9efc52e629a50491543ddf9b4f441be5afd9c185923a9eb23d9ba01208e90fa4a7c05e11072fd5f05246c30a4a48e9deaabb1207b05aedf38ba7fc2";
+  sha512.source = "a11ae8c79f40f47ed05081112f811242b5b5192e35124fdc6ce628c1a2c3cc73ae816f6ce43f9804c783072f9ffaef1f5a7bf9744b7439bb754cbd588b948729";
   hasRunfiles = true;
-  version = "1.40";
+  version = "1.41";
 };
 "glossaries-finnish" = {
   stripPrefix = 0;
@@ -13797,8 +13852,8 @@ tl: { # no indentation
 };
 "gofonts" = {
   stripPrefix = 0;
-  sha512.run = "2458194b2110314fc7e7af1ee0bb51d22efc6b1f59f315955b34609040d7712cc32d21ef808f024b61daac38131ef0bb2f60852b4c635bc8dc3ee7471c312883";
-  sha512.doc = "29d4752cc51027bd3e8b7c18bb58e97097d25392322b14d63c598b61299b2fe6fa7c7cb2d96b416f6a2c9697351fb071f44f8dd325cfb4575aaeab9a12b6ab63";
+  sha512.run = "736c2954a90871e8223091662cbfc2830ff9048bb30619ba825b9ec8190071231dc0166f76cb1915e849a29ee8102b6de38ebea1c0437ea5cfd26804807d0ea6";
+  sha512.doc = "cf2c6b23f25907fd817eef31a52eaaaa37514fbbfb8b5ac111a9c87fc92955216814eabd54c92473a548a50f9c9ce98167387b81f6a8bcc639e1958fb1ec4863";
   hasRunfiles = true;
 };
 "gost" = {
@@ -13826,11 +13881,11 @@ tl: { # no indentation
 };
 "grabbox" = {
   stripPrefix = 0;
-  sha512.run = "cf341ca65a2ce31117386be1506772ac5a4037f65823fd4443bab0324698ca1df4c940451ec358b07d206d5b29642c8e4002d8e08bee06011e297d3232addc64";
-  sha512.doc = "d6d5332df44b8f1d01bcd5a3c7ca3abad25e662aea4b75f7a5a78734c100eac58ed44f61b8e384655a2292820e38de74ecc0748ea19d0abfd5a9b83cdab6657d";
-  sha512.source = "c92705adcb16a60b6fa042a86f115a452474fce8d04f548221788341a905f1e0943cf6370f5fdec313a1199592539cb0f857e96b5275e5386a667f7bb11de0fa";
+  sha512.run = "d56aedb2c60216ff18af9cc2f2bce0c646545becf973c7d791db5a17cf593e6677c3bca7134d9d663e6826c249e0ee737128ff68184200f1cf7c09c308508db3";
+  sha512.doc = "584d8fc20bb49a9486426eea0c7694461e904375bd9af4d0030394d65c1dae8d97451244decfe3c00a59ee7ba92a5e8b5fcfdbec6668cc1ee3652657b7b04330";
+  sha512.source = "a82cbee93e9dbc9a2485f13783275304d11920ea201458175dface98da3545b4266be0402f4d39fe3f9f0a0adfdc2210244982e09fed094b7487385b65bb0808";
   hasRunfiles = true;
-  version = "1.3";
+  version = "1.4";
 };
 "gradientframe" = {
   stripPrefix = 0;
@@ -13982,10 +14037,10 @@ tl: { # no indentation
   hasRunfiles = true;
 };
 "gregoriotex" = {
-  sha512.run = "1dc3690fbd8224c5ce5cc07adc987567223f4e96c3b0b5402d60a16f70f61b25a59c7524a89d04545ecab423e9e3782ba8f0eaabfc1988789797afff8397bf7a";
-  sha512.doc = "3feb8eeb68bc2a747427272d7004e589f29533dc5735cd941e7eca898965f3d31c6c6a685c9f2f8956e43fc763373ce5525ed443dad2390868213741d1e463b4";
+  sha512.run = "b27e105c26022f7a9d04d4990f83ed6a73cb92fcfde1698c4be81faedfbfd67730d4957db1ce5b865820cf714072c842b85fc698dfe6cda0bdba100b3d4d60fb";
+  sha512.doc = "66e5170d2084c01b2a9cff2ec344322e1b76942d7424ca75306e7163ffa592806240ae0f1dab176053753dc3dcd2ea7f0db9aa9afd5d7dca8200e593b2158193";
   hasRunfiles = true;
-  version = "5.2.0";
+  version = "5.2.1";
 };
 "grfpaste" = {
   stripPrefix = 0;
@@ -15748,8 +15803,8 @@ tl: { # no indentation
 };
 "jlreq" = {
   stripPrefix = 0;
-  sha512.run = "c6cbf430c2ebc79a9aa95d1c919e4a559ad79015e635aa0b2fb889d8f6ce117ed357e434912889232dbf7c786c6cbf0fe4157a1517a09dad9dd3696fa962dd52";
-  sha512.doc = "da55d235b4211bb8ea6ea397eacf9fa388f9a3bf2def0e6c8e8088f3a7ad901dfade2c65a3efa7f463d656d7fd32413f374eb56c28679fa96f98453a766e2467";
+  sha512.run = "584007ea437fb77cfe3bf2bbf50975aab2e7de7a77a65f6ec5bc31d59050e180931e9c0126b6943f9c3be41b039c4e9b0a6b8c8c5919eb505faaccfbf0facc35";
+  sha512.doc = "8148420c7abf9779923e048b3f23321e44656c65fb36f1c0d16da95c5169ec38b99d1f59fbba7995d951c53b8a111880c10dae05ac0a29290a44af90f6a6f7ab";
   hasRunfiles = true;
 };
 "jmlr" = {
@@ -16128,8 +16183,8 @@ tl: { # no indentation
   version = "2.1.0";
 };
 "kpathsea" = {
-  sha512.run = "d1a698d20fecd29d9f7c2e6d0b3a62cdd61a22a796d5d9aecac5f34d6cd4fefbe1ea5fe33106df314c99433419418754585fa2c862fa413e2c4a1b690cff4570";
-  sha512.doc = "21445ef78776821d9a2920760393937c415f014bfddd23323b49dcd2c2e932dd7e4f5789dc482bb9d45abde9c3b38951ab631b4d332a67f28a25a77616b48229";
+  sha512.run = "12676ea4b26af792c1abc2a3189c103357b6af4994d3131d8d98e507af24f5d9666bfe4d8abba0ec984eec1ba8c99ab7a6d35813c8e053c79c82a7baa88c973d";
+  sha512.doc = "bd13bb8a5740df0abda5d5f546138504bf3b6bd54caa95e5f1758cc540af4bbbd055e3868c494f65e9bebe108038205d8537fcffbc821a8f17bc51119e5d479c";
   hasRunfiles = true;
 };
 "kpfonts" = {
@@ -16234,23 +16289,23 @@ tl: { # no indentation
 };
 "l3experimental" = {
   stripPrefix = 0;
-  sha512.run = "26550a592742a0fc83a9a3404be2c7824b7cc923b31b613e9d7652fbcef2441812b11ccd7a2c55fed0ba0eeaeec381a6166edafb45eb9354220057f81ef49e30";
-  sha512.doc = "5e500f34775f89eabe632fa2575405ce069176a3103a1e0a98c089cf2d64a09d009308875f0d292c838be66381103b586d967bfa48b9d6e3c64d185ef6c252f7";
-  sha512.source = "8f54e389de2d04964dc4a741879ddbbb9aace9e988e9999cb0784964d259c020e44f724e1cc834b919779522ea265f4efc9f7f8c05192199aae6514d49640e00";
+  sha512.run = "4f03a312643c50a841a14433981187a89f943994a246bea3c235d9da9de727be713deb1aaa9b3671039806400aa973cb0f3db9f6741ba32f56ea3955f5118e2f";
+  sha512.doc = "0a45fdf44a4e03be67ffaf313391748054b140817abc403459975e7398d7b951d8eda3ec7439b02d8e85991c1f68e6fa3d11672efb219be9b3ab41427d9bd5d2";
+  sha512.source = "78ac9e77f9c07cbb7218354afa2a6c25e5bbc020319500fcd66711a8474a1e8b515dfcccae62878d316875f33b0acb9357d326ecb884d24080282ded714cdbb5";
   hasRunfiles = true;
 };
 "l3kernel" = {
   stripPrefix = 0;
-  sha512.run = "f9335e63991efec4d7d558cb46a4fe050c073ce41619eba803695d31380c95ff84b05f1158353dcaf9d413b871d30276c522f36d0e1f3a851d6222e981b454f2";
-  sha512.doc = "866709c6ffe6c8b41e2b347c25ad9dcaabfce3c61be0d3f7a04ddff63c64f38a3ea05e1f1a0feb7ddd565278209bee3f67fb43b214c4df5da05f8c596617e229";
-  sha512.source = "70df214a57b04f92b8ca5fa71fa68dbb135ad6cf0e4caaadcc35acbb20a57899c2f35ec5d8b510230290f28890c44c7041e747aeb7a6686b62bd8c08db12b384";
+  sha512.run = "ee7e64ee630df11d380492555c5b9143ff570ff2058eab8eeead178aec42fea03767d02219361afed6fee60430b673fb86c5d817069f85c02a916cf7a5c1c2d7";
+  sha512.doc = "8c7b82a78c408014fd723659f10769994cf811582d840692dce3ad61d84da0aac44a310b9b3424f663953c8b3cd8832f7a2de2e3f3e6081f6346e997ff163a95";
+  sha512.source = "37ddd696b72c9a8ab6541d35749f0cfe26fede5397ca6c1e01b7fbc739932e26ed25186683bbb7475ff1276a859cb2221a132ba88d0ec2ad42e1c82ddee04c46";
   hasRunfiles = true;
 };
 "l3packages" = {
   stripPrefix = 0;
-  sha512.run = "492d1583f3a5029fda465f5da280112ae0a8d879e741f9a533fc9a2cbeb9e35b47aa0dc221cb86e2b01176e421f94a4b9211961153877bfd294fd025d7e9da7d";
-  sha512.doc = "0d7cb97662000a24b87a0102a818a4dcb1a7e7d7d635a26ca22de815d1080763cf39b2e47616b8fa9f1efe73329ae1874666b95efb759b2825bc9ddfad52e2b9";
-  sha512.source = "4167abd23044ecb6e611fc660fdac314c6409d3548235f30493321890b2947cebb5963750a9b4095e6247292b96f337a506c1f0325f4488adeb03f00ab10e4f4";
+  sha512.run = "a457e7c8b72d50aeecd49510d19635083b7822b994dcae8316c10b7fb646298ef962bff26a69ef3cab85b1061e7bb3398a7d75efcd1885a97e3c7314915f0b41";
+  sha512.doc = "06b2c8bb8daa09a01b099bc712d69619f7cc4680bc1dcfbc7983214447f3c8ef55ad9a501b6fbb542bc360242d935c9c440e22a0817a5562063b6377afa7a137";
+  sha512.source = "832b00128ee1c050dbd97ee88b32354bdc104fccfb2f4ec633c0f22cb555f65adcd703e1de1f1ec76e1471cad516e273613d8df1445366f9b957fd4effb92139";
   hasRunfiles = true;
 };
 "labbook" = {
@@ -16618,10 +16673,10 @@ tl: { # no indentation
   hasRunfiles = true;
 };
 "latexindent" = {
-  sha512.run = "59a147fb51f268bfcca015a5f745a811240f1e105981644a9859a96a2944bfb0521a628d6e079378479565acedcbf3b6db50be9863eb0d3f62a00e68a6c9a76b";
-  sha512.doc = "c3e0047fbb8c6e35ba79c484c490e0aa9c552586dd0694c7444c424d23ccfca755bd9ca47dd292145e6a7bb58c2cc181ba93885ba435aa7e361a723dc31a15c9";
+  sha512.run = "e8f6f5dd0cab6f203014a57d455996794acb84a18e690acad00f1740264b28da6e4a6f8aa0b1525c44fab01c9bd8bb9292a8bf9cacc5cd049a06c11bff57df78";
+  sha512.doc = "89d85ccc7faf8890b09c9e4818a07f706c0be9b39b035bbcdaf278016a78222cfaae0292d92b13f27febaf8d4c0d1e5078295bbaf08f3d17219c495c05c1ac69";
   hasRunfiles = true;
-  version = "3.5.3";
+  version = "3.6";
 };
 "latexmk" = {
   sha512.run = "7d87287a3e79af839f1cd91ff1ee77af493202c7eaab43bef1130fe0a9c5316a6a962c7f01e78149661ea758fa48701add4cfaaf6928a4bd3dacf6b762a96232";
@@ -17309,9 +17364,9 @@ tl: { # no indentation
 };
 "lshort-chinese" = {
   stripPrefix = 0;
-  sha512.run = "f85ac882758ba5c50ec816109e1367f55ff38e9d0524934eac4e6d55568dc45e160310750778a808f8d57eb4c9a8a19ccc0bbcceacc98b0014495e608524dbfc";
-  sha512.doc = "35cb925ea5a15ac8e110c7a200c91904c6e07f290db06d8c642b6ef0c7de488effd45b03d8163ccfa8c256f1f3ea64e5d86bc19767289782d9e6a6a47d286079";
-  version = "6.0";
+  sha512.run = "29c47ba7c96ea569e85df3b94962bb60e9d81259c9a30e04ff2d51bf667bab0fdbebb658f432907f4cc813bdf0f14acc0cb28b24e35f98a9e4278e1c591e6b4f";
+  sha512.doc = "5365dc7936d87d7af00909d9f3f3cbf4f0423777862407cb264a6a2d73ab9ab90586f7396ef606baf94ac95257742fba43aa1a4b48f59f01cf33bc15ae62b572";
+  version = "6.01";
 };
 "lshort-czech" = {
   stripPrefix = 0;
@@ -17366,9 +17421,8 @@ tl: { # no indentation
 };
 "lshort-korean" = {
   stripPrefix = 0;
-  sha512.run = "a0dec4209900dc30ea4bf42c664ab09d7eaafd6d805a3013de64f80fd35714ff5b014bcc0e79c4dd3da820c4ef435a1f801594cdc439409e3be86d443f85466e";
-  sha512.doc = "28a6ed95dd3b8a552779c3eb7f16b9773b4a429222c66e557a92624f4612edfb43a06bc1a7934a0f85bf3bb9ca1a7fb5a173376d0516902c26114f13e632df37";
-  version = "4.17";
+  sha512.run = "3353534a09681a9f1187156bb6cd9a3b4586b135328a7ce606a0e3ef15844d57ac76b5b55ee7cd42b1dfe3d67f784d4f0682c3ad0af0468ec2433452127b52ff";
+  sha512.doc = "046095e09db9664f68b985882ac92da51895342c79a34f8045853df40d868a2d60c1189b93e47843ffe6fd4ecaa5e7144eeb68bb2954190a9d6bd99e9bd50de4";
 };
 "lshort-mongol" = {
   stripPrefix = 0;
@@ -17505,10 +17559,10 @@ tl: { # no indentation
 };
 "ltxguidex" = {
   stripPrefix = 0;
-  sha512.run = "d52cf3b8ea9d112dec8d96ccfae3c1d8575d14348a764e5ee9291efb38e68dff8c69c37150e6c70af72768701f1899e76a4467c0daa7c7c16b9144aee12e2a94";
-  sha512.doc = "2c6587a07cc9e2ff306992497b0ab06f366929476ce4b2b1040b2f734afb480c609f990177efd41ee82a626a70fab99841092aeb44bcb2ecb5053ac28ea8a64c";
+  sha512.run = "bb808c7fc1d3fdc7a4d065822a5ff67113bd9fa47a60762b5674040c52149cad14ecd2d0612216b15bcb9684e65e9b51312f83f14030e66de37ee30dabbad434";
+  sha512.doc = "534e51a54903e1bbc783b5120015178c48a1a9ff3b06b2121bc9f79c95b7fdc1bc64c374af27a357a44c67df45bb70699d788c150c625d7d949acdce5b109a3a";
   hasRunfiles = true;
-  version = "0.1.0";
+  version = "0.2.0";
 };
 "ltximg" = {
   sha512.run = "388b4826e49a57071f5dc8718d02d9f62f1c4f85368ee9e2f3f435fecd80c698cd3acde79d0dc9edcdda46e1cb2386e6efefc12a25b79f6ed73c0b5e5ce1dca6";
@@ -17748,18 +17802,18 @@ tl: { # no indentation
 };
 "luatexja" = {
   stripPrefix = 0;
-  sha512.run = "dbf8a1967627320e580658bc9718bda8bae510a3bfa44b1a4452968c2cafa184c876dcfa71b8773abf79874eb00242da0f1242e52d141578b3255b4a3cf2dfe4";
-  sha512.doc = "5c5c3875027dbd4fb2b2364d41ff8cd932f72ed0f165b8d935f9af451ad278d1572fc187376ef95c390e97aed8e3c3cb2e91fb1d77a9db392ec9b94fc4d322db";
-  sha512.source = "8737223b7def049aac4797636552352ce8d6b774b6765ecd22f2a637f27c0df4f7eddc4691e6d6094f9c7f471174432d57025eeadce16aa2933e7a4d62864ad8";
+  sha512.run = "d524e3e5a24228de35610e6da75b0a1b1922919729e9253d3cb7db4e8760e4d6c48e2a3abbc6dbc2062714f549d11d531463fc720ec7b8e95a35f49ba8c7cc83";
+  sha512.doc = "da96727fd12c39ee6b2f48abeab03a63195f252e4237d672cc870895ed718ca4e769ce1f5218d0928a0662efd5f27809a376bdc769caae27df9849c55585685a";
+  sha512.source = "e47d4731b4f48ad220422f305bc6c017f0c405f414a9e2a5fde2823e285d935e918aa2f1b0c748a0743fc82b2c3e620d0f9f8eb59b8747b8a984f6b2da188451";
   hasRunfiles = true;
-  version = "20190408.0";
+  version = "20190504.0";
 };
 "luatexko" = {
   stripPrefix = 0;
-  sha512.run = "6a3ecbed044b40f9460f3305ec5d6d60537c5f15ec1a5ece82b498b385c9773c27fd8475135d055c8d0514eeac2dc75c08eff35a93feaf4c2abb3d1978398cb9";
-  sha512.doc = "b2b286b574ea364b097f78e86ba88df439300323c0d41a7bc208de0ef0e93705da7ce4be497e1885ab9183a7c03b9fea38a57ad19c0b9f3072b40c23f4c51e60";
+  sha512.run = "d0e3ab2f81f719c4065c0c39e0262c9b8cf9d8e7bcd96a8dd6d9f57dd3ca8c053f4760846d325600bcbb48fa39e8caeb30f8c11cab3acfc5d96235652c249c1f";
+  sha512.doc = "b1bdce50e6c95999422df7e0eb317dc02c55a38175824024d3662c7c56976077f63fb73857ee3d3137f78072066dccc90203736cc0d7d57fd1693359cc83837a";
   hasRunfiles = true;
-  version = "1.24";
+  version = "2.0";
 };
 "luatextra" = {
   stripPrefix = 0;
@@ -17779,10 +17833,10 @@ tl: { # no indentation
 };
 "luavlna" = {
   stripPrefix = 0;
-  sha512.run = "1dba9aa8285beb7091b0b4d7d6e19ffceffa4cc7dfaeba4954ce9f6af31ade813bd42414f9c836149e75f24cdb589c5ec930629261629d3285a087a004a295a0";
-  sha512.doc = "8c964c659d9a7e55496b03c6b402dd33d25fa11312980502a1e92006e2290975d59e24883d4126e67723fcabe110c1b2803e00cb10fa1d16c5776e2f1c2503d6";
+  sha512.run = "532172433fe45c3b6a81d7b788f6202f46ba0685da373698629c11177d298ea81a30d967310b52c9055fe2dce6589e2ea67f08be9d1d3da5dc1488542feedaf9";
+  sha512.doc = "6e6c7b0d9701804b557605156b391815497bc7b78d7d3aeba172ad89e3f83d4cba7462e3f045d390d4f7a458f9b344083caaa27821a774f68b8e9cde476e9bda";
   hasRunfiles = true;
-  version = "0.1b";
+  version = "0.1c";
 };
 "luaxml" = {
   stripPrefix = 0;
@@ -17792,11 +17846,11 @@ tl: { # no indentation
   version = "0.1h";
 };
 "lwarp" = {
-  sha512.run = "ea22613c2e75e9f644a92d9149b22d4d2536a204a82434860115b1cbe4de1a088bad5db6c8ed3ab7c6f7ee21c1e3aa3aab31ab079ebac7e0767c6db76d62b6cf";
-  sha512.doc = "956060a46318c6b951c09877bcbcb4e21be05ed601d062e7e6caf114f17a8785b8e5ab51bebd866e15fbb9db0a35fe8cdaee53df7ce2d96be42c73396fc75c3a";
-  sha512.source = "ae606b471a08d92c1dec4b188e3faa299dc90760a83f8c78a44626c4584e4c86c11c35c537e7cb4316102e212374392c86f5c89837543dd396f60567265b2153";
+  sha512.run = "7127a0597e5651a6c5ba4c95c36d8610081765eded09dbffdbb7e10a650f8eda557e9b988358117c481064cb2d7f17f43833031bead0104de61e0cd1975282e1";
+  sha512.doc = "1fb6f6ae26007beee446aca7b198bc766c33dde3ad4c104a6e1586741c1250a97e0dd280ac3e09e8947822712d00a67ce836210baf189341b10cc81fca43eb5c";
+  sha512.source = "1e6612b35ab117e9cdee8828f1daab404e79495de6e50e8db3bafb60b83dc2a3b7c0890fb26437b83c4a3af2c1e2ce878a47d67d368686e6f113057e838c7aed";
   hasRunfiles = true;
-  version = "0.70";
+  version = "0.71";
 };
 "lxfonts" = {
   stripPrefix = 0;
@@ -18033,11 +18087,11 @@ tl: { # no indentation
 };
 "markdown" = {
   stripPrefix = 0;
-  sha512.run = "7efc7ac422cf257f1fc56766aae6170d8910ad27a72aed6af298b365eed48397dbc1645edce6752ab0499357c5ac58cf62675fcccffc9eeb17ea97439ad8c7d0";
-  sha512.doc = "4845979458e053c9bcdd373f47a5a30a01eb46a1055771f8f3d18ab23f4d475163ce4d1d947597fecbc4321278c3847cd42cd4ce52821ac2f1487d518bd65beb";
-  sha512.source = "df97a62f61e542fd2db621974205089e5d380d9016457da19b4bda4630cbb294e919ecdc41337dd3fa90d066ede28d39b8e837197f32072809eb23feb041c05c";
+  sha512.run = "c17f37998b3623bdd94f074d4f47fc871e8cbf3ffe961d1933ed2113eb90219cd74105d5e35675597376b64a854e89eef07c629335079a9b131f827c6839713b";
+  sha512.doc = "34562bf94ae2a4c9dc415b8c4213b6f81d1fab8e92d1b6da057997c6e32fee652fbe7245bc2c7b9bc188bcd9d0b64c7a01eb1795874df473833730a551980cd6";
+  sha512.source = "b90130e216957b4612283e3316192d3e0118740a9d43cb205bc429e008832054a23818eff2bcd3b23f12a3f27fe3a72f08e361b15c84cd6efd13173909c61ad6";
   hasRunfiles = true;
-  version = "2.7.0";
+  version = "2.8.1";
 };
 "marvosym" = {
   stripPrefix = 0;
@@ -18155,11 +18209,11 @@ tl: { # no indentation
 };
 "mathfont" = {
   stripPrefix = 0;
-  sha512.run = "3bb85dd755bffc8048078955aa23ae003b835a18a01872004a1fbbc6bdd8600df1141132e80b31f80866de314d1cda462435d5a63d87bd249bfa62f4f95fa63c";
-  sha512.doc = "0e9b30de30595e54300da8d35619d3ebb423a1742a23eeccaeaeaad9708e485328b5da2a97d65be526b260a6845c2190d5a2f4a0df0833d7c66ee3a652eba849";
-  sha512.source = "8d1b6c030ea025289c54b629f8b3306376f4b6743545c4e6ef7497a5a10a78ba6946b8467d57b32d6e031f93138777185478e6496a0b81c953e174ae2db35985";
+  sha512.run = "bf99697b79edd78de3390556b030125cc325da1d3dbf28684f9a3324a2de614d1582a8306797e8cebd6be6000a3be64f178e6cf67a68a3c68f0f74757a652fa3";
+  sha512.doc = "4caef345e33342b06807d38097b4d3bd8a51f9f3278d069ce73c35b10dd72ca9e48f485a4870de4e2b3d827d1a433b4549a562c6eb9be68b2823bbd557f98fda";
+  sha512.source = "c9c569ec7b1e740212969fecce09008455fa6f72b28f00cbe62bc5c2087600f6c368ca4b49c312a553f16c5f9f416a17752a70c3e00885441807278c81195429";
   hasRunfiles = true;
-  version = "1.4";
+  version = "1.5";
 };
 "mathpartir" = {
   stripPrefix = 0;
@@ -18317,11 +18371,11 @@ tl: { # no indentation
 };
 "media9" = {
   stripPrefix = 0;
-  sha512.run = "b6c60d76d7a51f5ad88a3b3e6f651a180d8a8bd67e825449eef335dc5407b1c9a9d001620992198f35fc852fa63065fb6a7fb61b10d9482cad8eb2f2beee7a87";
-  sha512.doc = "a23870f84fec53e07328262ba2c96f5133198ad43fe03bee5ef4fe513c070025edae4a8fc01f7177037c37765a6f2b6bf989a9c5705631cb43a64ea159167718";
-  sha512.source = "920678c93f560b85a1f07116bef3a5ee7c3a377fcd12bfb18e03ed7bf119d52ff182e9c8284e8a9287ee92f21f55f21b02f37c760e9c555ea5fc2c6941614871";
+  sha512.run = "c9231985d52c20f92a200b50dd4d5cd296d094c977219d5630a1df71ba2d2bd54c50dab58be0267aa4b73223361c649fbcae596f9220839fbcff95ef5a4330df";
+  sha512.doc = "fc923176cced2f33ab5c37fd73e88234620ac2519347900cd05c2415acf131dcd0093a95577e7b814b7e038641bc2958b0048347d1882a80aaa00e63e44717ae";
+  sha512.source = "962fc10b0b7edc5c2459198d79f5562b36782ff163d2a5f499f5070504fc57b2815cba43cc9520db970d58e4eb1cfac0bd5428dbe121d2cdd272b76c67ceb0e2";
   hasRunfiles = true;
-  version = "0.95";
+  version = "0.97";
 };
 "medstarbeamer" = {
   stripPrefix = 0;
@@ -18518,11 +18572,11 @@ tl: { # no indentation
 };
 "metrix" = {
   stripPrefix = 0;
-  sha512.run = "4b5cdb8e5e4036563942aeb20f190094824c3017c0f41dcc3bd17d99d91e207c1bc32abd515be3be992de3cbf15defeb45b9427550af321e437b6e65975a05d5";
-  sha512.doc = "2d341dfd5ab745cc07341137811c279a4646ad2d5cdec22565aac36b2f01dac3fd7ffc2b8bccd4c01edfbe1d035b1a0c392ff944d29fb8e337c5c55957d929a5";
-  sha512.source = "a0429ba6355a73cc075da271d75df942b67c02df2bf07c29e4f5e0e7b9313381deadc187273f0711f8f30c639e9f1ff55ac4ae069fddfb43b80453e8c77b7eac";
+  sha512.run = "710ca5af6d9e3a43e0a74dc1497c92cd2370c594887a4c9d46eb211c707c28eb03fac44ffffe398365f70a90123f18a7922396f3ee6df6e01df00504138be3aa";
+  sha512.doc = "1e361b32a011d821dde3de700446c3e726d600b074a2bc7f46c7ff8a06201b4db5d2b44f1ac39ede57adaebdcdd7d18b9fcf8e62fb9e0d64bccee132d2f4690f";
+  sha512.source = "76c3329b8cc8a2fed83ebc2f62eff62a5e270b623e136e675b5ee42486a47a1d57553319d47bcfa8c18d4ab15c3f485ef9b52520d6f2d8ee892a724a3832a663";
   hasRunfiles = true;
-  version = "1.3";
+  version = "1.4";
 };
 "mex" = {
   deps."pl" = tl."pl";
@@ -18773,6 +18827,14 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.8f";
 };
+"mismath" = {
+  stripPrefix = 0;
+  sha512.run = "4ed92600bb6f221189d92ea3978d7a47501a028050bd42fc7514e949c3f24c5d5bb1cd99674052bde17ab7e3524d6e89b059a8bf32e84c4e4f631876ccc18f53";
+  sha512.doc = "e6a243dd6cd57b472b1bd441bcf07b5e887c9144d3e71561947c1673c006890b50555d742d73339386211c159a53cc3babd33d9f5dc461d2ab4526f72b4490df";
+  sha512.source = "0b67f0564911ac1694616a71568e6248ba5700b4f7cce61e47b8c828796f9cc6d5e3ebd5b4ac8ae7a8e4d09a1be06d87441c83f4a7ee00878d49b614a8a65bda";
+  hasRunfiles = true;
+  version = "1.3";
+};
 "missaali" = {
   stripPrefix = 0;
   sha512.run = "d16285296232f45ba3eef2e427ecac59b248f9788abd5b2e9b9007f2013bcc52ceb482063290e3ebe6ea625adefdd05b5948546e0a4c17377a6e4de30ecca041";
@@ -18812,6 +18874,14 @@ tl: { # no indentation
   sha512.doc = "1367bb1bc5dd62faa89294141b74c7d2c9f5fd0acbfc37285421f9ff514ab67201de9c6a9070c5aeec396f0923afc8e10c5ec307fe89ad016ac167f33247154e";
   hasRunfiles = true;
 };
+"mlacls" = {
+  stripPrefix = 0;
+  sha512.run = "33054740797bcfd485766923ac117f9d5949dec6f14f2310f24a40c08abceb0b0e4a647e5303d1dc116aa00892d9f4a888a772844a4d75dc2a7d47ead20e7cc3";
+  sha512.doc = "503ab831037123d7f7dc73acec69842bde41c6ff002efac4caa471a65ce371d592963d1a5a57741fdd4fb963a5e0a426257cf1afdf830f963ac7c82a16c1c993";
+  sha512.source = "715562437e0b922bfadebcf4d158d1197d06ef597014c0de1e0401d27cb890ff651273d9c41ee6b328f6967e54d6badabcd65f4a3950caac421d57871cbe4621";
+  hasRunfiles = true;
+  version = "0.3";
+};
 "mlist" = {
   stripPrefix = 0;
   sha512.run = "23466ef3b73d8476c69632fe0c701f3ec675250b534fb4451cb0dcaf93c30a649ca07bb58cfbac89054cc31cc1219daaa1e7f746e6689927573175d42f78bfc0";
@@ -19430,6 +19500,13 @@ tl: { # no indentation
   sha512.source = "33579dd40ba708e2e8a727f923f727f893f2f8e9562d369b1e025b50300250010d2829217a7aa72c1ee5781f3ed501e60b010cfc3cf3211b4bed1168494fa4ab";
   hasRunfiles = true;
 };
+"nanicolle" = {
+  stripPrefix = 0;
+  sha512.run = "19370551984748d28de078410056d6a31bf0d143075bcc672e7b48c4b77d59c08cb41af70218c01cbff752e37b799d1aaf016a3ef8eb0d9ea2bcf60e22bafe1f";
+  sha512.doc = "48b5a39be888b6a76fc2ca5996d13d60c20094061a4c84c59c212c6bc3fe57de2890ef317c69b84230e7430cb922775258b0a08f5090556609fc2c80f6e3f02f";
+  hasRunfiles = true;
+  version = "2.00";
+};
 "nanumtype1" = {
   stripPrefix = 0;
   sha512.run = "fc775dae204d8f1ca7e05005ccba0bd568f00819519d34b2282028d7f2b89b9c1f9a091ed192def7281de97ea97c75b9327727489e8ff88585bb97cf5e8b8f10";
@@ -19790,11 +19867,11 @@ tl: { # no indentation
 };
 "nomencl" = {
   stripPrefix = 0;
-  sha512.run = "63dc2d003b60e754b3d6f131c3b8b2b116f17a35eed85e04baf8df8f58091c553a764f306aaeaad314a30e32eaaa46cfd5b0c741e5773750854e15e9993be090";
-  sha512.doc = "2353fcbaf0846567d9dcb5e4ebd9115b488d48fdd74b9802ea029247857d9b681f07a3f9d5160be751bfb83ced9715178ad61c41c5343edde8fb90f30542c06b";
-  sha512.source = "0e923a2474ef2147d3b5d6faf96a3e6c4f097487b51161a1a95a2f2e771012346be95c98fc936cd0e134376b5fc5a3c45bf82fc95bb962e90e4edcce4007a361";
+  sha512.run = "00f02434a164b721d996032ee97e3d6594b3e1119128cae47ef759a935fd454ae477648d1c1e506673a139c52dd8e8ef74b349748759b109588eca353d390604";
+  sha512.doc = "b7a2659e324207e37c38d37cf372c237cc94a3f8902bf9d907ed2a45ecfa94d463b550a4c3339dc75825a36b1e89e9cac771cfb2ae6bdfe3ad157aa235f488d2";
+  sha512.source = "ccc6093b379548c03a070b6443f308f757ea425148ab32dabafc3c271937f5d090918ad6f3c9f013bbbc6534c12dc9ffd7e8786f22999a8640650386b8ca3e30";
   hasRunfiles = true;
-  version = "5.1";
+  version = "5.2";
 };
 "nomentbl" = {
   stripPrefix = 0;
@@ -19887,8 +19964,8 @@ tl: { # no indentation
 };
 "noto" = {
   stripPrefix = 0;
-  sha512.run = "d1083387c6023d5c6efd8dd6adab614222478a553b97083da94defe164606b5fd63f1792705ec4f660dc0d513a3188e2e96234c4e508af6e9e9d351e40e0fa8e";
-  sha512.doc = "77d5bd7f936bbfbba38619676fd9d373e4fe0ad88445b69f0ecdeb7b57f2e951df27ee2a2d78d8409257505caba0affdcdc661d37b228ed5dc8be2796f7bf3ec";
+  sha512.run = "a7ee41711218a74b38cea95159d8a13c1c7803be2b0ff64a0fe0b828f44831bf82a05ed24fb56d8c9a0c8acd9bbdca425d85fd19bdc2a265fba538f2291be8a4";
+  sha512.doc = "552c8a7c5b417be98bfdaae386e2149dc265664d3218e910df2b5573d757435021551a86d565d4e1367fb62401218e73b5c39bae0adcbd12fa5d30a88d0a4a7b";
   hasRunfiles = true;
 };
 "notoccite" = {
@@ -20158,9 +20235,10 @@ tl: { # no indentation
 };
 "olsak-misc" = {
   stripPrefix = 0;
-  sha512.run = "80fa34c34003906b68d3c098ad5c3a3136573fefd2f9ca18a57aca7e301b13797098bd9d28274b02def2698c4bbbe423964788a7dd6448523f8622afc855a07b";
-  sha512.doc = "ae767ecf4d2443c5df82815832ba767cf332bd82996d7ea7a042012971e93e153e403615d630c67321b9acc3ff0fde240bd3adc7fdfebf8b3f77f9dad33d3368";
+  sha512.run = "17f360186b44fbeca93ebbe6bb99c51b1815bf376272de824e8a62474e59a1cecc09757639d0542270aa1f1c84ad8042f5859032a141f353b112ffeb8f5ba866";
+  sha512.doc = "da6afafbde8ece27fc082b15ad29fdf53ae08ec8674f138f1a45afd39a1cc0a906287390986406b4c5aaabc009aee1843560f078fcac1aad2d7739ecf3e16a68";
   hasRunfiles = true;
+  version = "May_2019";
 };
 "omega" = {
   stripPrefix = 0;
@@ -20227,10 +20305,10 @@ tl: { # no indentation
 };
 "optidef" = {
   stripPrefix = 0;
-  sha512.run = "7b22da03c7ce7bd31ff9ea3644fc587714845cdb5adaa76a928e697b4f17618f42363ecc513d4153f7e6618502d9f2407466d6a33e4f72bdce2ac49e013859f9";
-  sha512.doc = "a10d5b35cf62631f45727798f920a542ada55791aa1d6f69e8d10390de90e2975292c3419392c324f7005d44ad0c69b376ce6781d97a82564882e055466f265b";
+  sha512.run = "dfd704e585df8d01b279e67ea3a2baba6e86ddb9f38bc9747e370580a5f218e7ae4446d2429fc6bffc605ef0ea56c8077a8f41f3ca6a8e857df29d0e3f328143";
+  sha512.doc = "3b80346a15a6e1d7209c3584d4fc9de944c55867ee7f21b018300b87615c0ff4fbe290a8683088c0e81f0eb20cf514f13fba0eb141808d8e5f5986c75bc9546d";
   hasRunfiles = true;
-  version = "3.0";
+  version = "3.1";
 };
 "optional" = {
   stripPrefix = 0;
@@ -20897,9 +20975,9 @@ tl: { # no indentation
 "pgf" = {
   stripPrefix = 0;
   deps."ms" = tl."ms";
-  sha512.run = "9b694303e40b7ec6f431b8c0ba7a5b01ab3038f0513cb82257f09f56c79f954a2c32e0c2c5a96f6b6db027d8e527625ad35f2ea1e0418baa9adf80d9039a0080";
-  sha512.doc = "2bae837eeff6458306c259045f1ff85713c83de226aee7fd9d64c5794cae88fab7a1eeab7cda171eead5203f1e2b1ee887212580fee6667b201707e0efee1ea1";
-  sha512.source = "1a8ccd91cf81952e35fea010961c2cf15a6604557db484b3fa5a3630ca1e981e743609db86c10681065dd87cc5ee6fff11d774abead4b58424373f7ab1e31403";
+  sha512.run = "a129bead86d9dc9d94cbfec2f7b92fa354143ae8148fc64605b287f61555402ae06b55c94f186f3dbaa617603961103432e2fa57fb21fbedaecbe4da0a981f5f";
+  sha512.doc = "b7fe96c13054440f040d1644075b6542502d641cb781f51d8314a08103e08cbfb8a66809c25634c2a7eb8d9aed180c1505e783a20bbc9c350ac1a89adc322b75";
+  sha512.source = "fe813e6a81cd05021aff346fcd81b98ab7e8948faf9498fae4eb5044335fde8ba5af66d077b7b91082d44ddd273ec4fbbe89bc1a20caf2d9ecba59c6f96bae30";
   hasRunfiles = true;
   version = "3.1.2";
 };
@@ -20970,6 +21048,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "0.21";
 };
+"pgfmorepages" = {
+  stripPrefix = 0;
+  sha512.run = "6e40413358c57b2f16153c12a9f227563f107bbb966c795bd2d1d0dc7444b2acf7ad72631f23903941516bea803e4c539399884fb4e479abb61b4dc9a5bde428";
+  sha512.doc = "b8e0949fc1aeec50514fffa3fdd88ee96017207a39f1d8c15b326604192eb2277ae6749c5faa8f531bbb0e3ad3d0e25d3c0478583538b2a8ffbba5e3f780c9ed";
+  hasRunfiles = true;
+  version = "1.00";
+};
 "pgfopts" = {
   stripPrefix = 0;
   sha512.run = "39b29273305a894c37bbb8f2edc899eb69cabed78623ec5ac66d6a75fd7d6b344c1fe4813f56383acd1c51acdd099fcaf3e97af294c5fd63ffe47e25e9cb9caa";
@@ -21356,8 +21441,8 @@ tl: { # no indentation
 };
 "plex" = {
   stripPrefix = 0;
-  sha512.run = "eac4b8d4e6101a2d679ebdf2218ec5557f448d99cfe2cfc381d181dbdff9868e4489d2a8e5297742952accba8c2bec973b862f08fc9b469db9bf795f4ee45a18";
-  sha512.doc = "0caa500b60bc96d7a35c84f6a84803019e7157480981a5a7c3c0a7bf801c829005529636096e74353de6defc6f1d10b03f2bfac98003578fac936c73c0b109ba";
+  sha512.run = "e690b707e12c464fdda1fae15fd9cdf8e7404497cf421525340cd207b3c709d133bb0f3e47b31280c4d507b28427ac3478315ebec1e5eb9da094f4146bf8f3f9";
+  sha512.doc = "97b962468603d901304c391807982f0a9668b71b2403952a78af92a841e644d0dee3420e48eb5c6b11ac05b4e692b90faabd2c2fcd746bbf5ec77a5744434493";
   hasRunfiles = true;
 };
 "plex-otf" = {
@@ -21439,11 +21524,11 @@ tl: { # no indentation
 };
 "poetry" = {
   stripPrefix = 0;
-  sha512.run = "e86a6b8199f93f14c6f5921d4e38cb3b5e2997838b44f5d82f1701199a1c2890591ec7655da64a1bb44d9fffe6e290cb2c752b23cf58f197615974acee8523aa";
-  sha512.doc = "9b3c3f14a5007f934099b52939deddfd39ffe1631a901b2b8da7c912c309421acf1cf07083d3cad13951c6736ecb929b59ac5ab69d6097dab41dc8cf0139e6f6";
-  sha512.source = "92ecd2e7dbe534be2c7f524bae29db4d998b0e6b5880601ddf94f9fcc5f953c1b907c3d5902abf3abc6e59467e3f631d1d88736615cd9ac49fa0d94aeff22156";
+  sha512.run = "72e1de3a851aa2f23bdc34d4f85674ae6479affda0f6f1e9e1b500b202fd9cef823a04d12a7ef2f9fc195f867c7344f88f6990b97cb95e53d9fcf5f32d8568b2";
+  sha512.doc = "8a5a23ad316171ba1f00abbf905eb767676de2777f49c33692087356462067fc9be82e50b26dfdd7492e75d9b4bf444368dc98205a294903902f7a2f5c96a90d";
+  sha512.source = "afeb5b72d5064418d0e2c87bc13516267be905d10949b42660cf8d5a589287209162e41c52b9214492bc4678886fe6b4ce79e5a2da3924609ae5aa2ffdbd93d6";
   hasRunfiles = true;
-  version = "1.1";
+  version = "2.0";
 };
 "poetrytex" = {
   stripPrefix = 0;
@@ -21706,13 +21791,20 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.0b-4";
 };
+"proof-at-the-end" = {
+  stripPrefix = 0;
+  sha512.run = "18b3b9bc499f1c47606e846dbc40df347d2aa56f2c036c2302a9b58083936eba36f680d3f153944f34db0a003d45073331d4bc38e56496f55c4c85d188164290";
+  sha512.doc = "a6a846640fb7f28934f82d793878f9472a95c614d9ddf83a7201dfda7282322d46cb143f14d84b77a2f6f746183bb7fc61e7542fd4691092f29c9dd8eca2b86a";
+  sha512.source = "9e868355ad26be9cb707766288246711bbc6b093fc08c94d7031db5ea10fb8866359f5bbbe6346676b8f4ef4c24ecda270852eb0f54a476640cb4705f590dd0b";
+  hasRunfiles = true;
+};
 "proofread" = {
   stripPrefix = 0;
-  sha512.run = "c5c018f1002c1868bf10cee9a537e5abc7281a5e15584ad14dc5344d4316ea99bf2030fc930c839e5acd321b224550da11924518590d628405d1589b978e3523";
-  sha512.doc = "60097c6918ecdb7a542f3689cc936bfff35b37d9915275c4cc4d604e47803de5113e84ef655035084f74a26ed479cdd785f31d9f04399bc3dd750ee1405ecd58";
-  sha512.source = "f14b3237561eb9c3094500cfa4f72b19d8c10eef9ad1f96d787a62533642a64d9d1af652630e79f595e47608ea1419210e4391346ca3b0727eb62ad600413cd7";
+  sha512.run = "ef0d35bb06d1bf31cdea9aec2f342eef4b8cf053863a26f5c223c1966f6715a547fb61b2f92d4ac273c3309fcfe219f9a78bdf8c9b3ec3886bb96dabd7935033";
+  sha512.doc = "6b1ba0b1e009e2f7b337aebcc5c54882f2ef3f2089261d3b9355cb0adfec8aa3c7f207636955979cc0a74554e5878423a23982340bd26ed3c2a634f821497565";
+  sha512.source = "9a434d59a1540e1dee97e9baf1cda034f768a7a24e1deca7e0f454f7d7918cbd7645e19454fa7683c3754f80e1c9da54b3b2ade2dd58f4c332d2422fe1690935";
   hasRunfiles = true;
-  version = "1.03";
+  version = "1.04";
 };
 "prooftrees" = {
   stripPrefix = 0;
@@ -21756,6 +21848,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.13";
 };
+"prtec" = {
+  stripPrefix = 0;
+  sha512.run = "df1ca341d9e84ebca2acf40cc4a0578d0f1d3e608ef15263dd79516f5e0e920970babe3c706a0999e7f5f7252e02200696f8ef05aca86d8834bf3064fdd949dc";
+  sha512.doc = "b3f92fe94efb18d3072f12c5bc21a4f8e72d9cff3516a5730e91042622a63163a8bb0cc1297ec564b8246eca4c2574e40e4cd39a40539b917d3c88064ec057b2";
+  hasRunfiles = true;
+  version = "1.05";
+};
 "przechlewski-book" = {
   stripPrefix = 0;
   sha512.run = "18b9546576957553b477a1c5a90e6780770f18d6aced92b17017c44770b6bfa9c3cf928500a9e56c6c67f45d375bc12ad8ebc97eb1589f3cf7b5b3ed2f7b55c6";
@@ -22217,10 +22316,10 @@ tl: { # no indentation
 };
 "pst-marble" = {
   stripPrefix = 0;
-  sha512.run = "4519dfe398f8066e22ba0c572ad05e62acde3d9c0ca5ac9aa6363d7f273f79e2e078fd82e0a9360b90e12244fe0102937f5ca21c604485f1226ba1e2539538e1";
-  sha512.doc = "13495ff6c08b5b997405ec94d5642862d3aef3ee3c83501b6afaa64282d735ee193419e4aa14a9e07ebd9638013d40110ca2585c37b9989de0e85ddf3fcfdcde";
+  sha512.run = "e16ea0ed61c6548d43746f251bf8581a00863370b73d46077e5510fd167d63a539ab4543f0ad7db704571b5274cc5756fb713e5182c8abea404708215a98849b";
+  sha512.doc = "5684abd4913353b7a4953ed1b5878183f1c10dcc1bdecea6f3e9e6adef7c73c7f16cdade2b5e18f4a645c203dfb15a3917740a7638c410002eab892bc5ca6acd";
   hasRunfiles = true;
-  version = "1.4";
+  version = "1.6";
 };
 "pst-math" = {
   stripPrefix = 0;
@@ -22614,11 +22713,11 @@ tl: { # no indentation
   deps."arphic-ttf" = tl."arphic-ttf";
   deps."baekmuk" = tl."baekmuk";
   deps."ipaex" = tl."ipaex";
-  sha512.run = "8a8c3e44a9a9d0e1f062a14cfed29e6f28154a7bf45538e195c2a90c71bf1a50da7a8ff4d876826ea7c13e0475e5794c84bcad7c13ee22bca37fd72ea74c8a18";
-  sha512.doc = "9b1b00215d94999269dcab2e5810a254b0c02d45cdd4b281d141a04e3795147ef4eb6941a65412e58b53c13c144782a0622f05790493c329686f2d5dee4bfac4";
-  sha512.source = "31c3c75fcdc3fd5471529db6aee707930ab4f598e0edddb1c6969ed5346256c79775c1f2053faf3f67d838499fcf9d21d92ab620b025ef678b1ec847a1b50090";
+  sha512.run = "8951d9e1bc4b2f2e4ac7bc5cb3b56ddd3924684c65edb35ff680e72ede7aa3f15b92a1cad39d8e6652cf76abaa51e72115aface47068031c6b24fc82c5e6531c";
+  sha512.doc = "c5e0f4b4ac9c657b83c27ced5bf3d4eccf993db6518fbb750e8a0b91752b40193a947a3ac2c53a82270be2f8ea736711b5a60e59f29c424bb3ca612038be8972";
+  sha512.source = "10b3aa3fabaae3f7307861401b7b47e14b62a5f075fbf79dcec44e99ceaccd2e208b09aa9733e850d01938332c31ad399540b5d98a38ffe29261aaf794dd66ee";
   hasRunfiles = true;
-  version = "20190318.0";
+  version = "20190506.0";
 };
 "ptex-fonts" = {
   stripPrefix = 0;
@@ -22863,10 +22962,10 @@ tl: { # no indentation
 };
 "quantikz" = {
   stripPrefix = 0;
-  sha512.run = "8eff36a269a275e0d142096d3674637c98f07245b08e4dd2fb9b06176d98f8cc123a07a7dff94893d673aedc2e53ce57d805c0c2904a095bc79d5eea64a19dc8";
-  sha512.doc = "7c81aeabf859d8bbf2beb8eb3f102b99d1f6692f0a586d9dae9c41a08a668f487ad3a8e5382aed50f0625fb85281b08bf274bc967f7be285fb539c0b868116ae";
+  sha512.run = "0d6946eeee69573a3c014a16c985da8ed193be32511723dd6302978851d9ac729aa7248be6cb152bb519b36e1b04bdc741b440d9746fc8106d326af67d8d10e2";
+  sha512.doc = "8dad4e65191d092b497216ed8d57249cb6edfcd54481bac8b1ca8af9734608b9f4f54e260be6ffc3df93353f81eb839db6c68e874a24f62acbb4613370578efa";
   hasRunfiles = true;
-  version = "0.9.4";
+  version = "0.9.5";
 };
 "quattrocento" = {
   stripPrefix = 0;
@@ -22907,17 +23006,23 @@ tl: { # no indentation
 };
 "quran" = {
   stripPrefix = 0;
-  sha512.run = "1b2e08b203093528b1a30eb11bd9caa1360631bbfedcbfde8b46eecc7a0d4ab72844b65aa29738788854981cf35565e332177e3936b9006918328683a04b200e";
-  sha512.doc = "cd6281eeb6075f934f21885e7441053e179d7080242fb5bc7be55fa6d200957366fdb85fef211e7b9a94a4f7c281bdd556c07f52870fcd1b1c06836b1322aae4";
+  sha512.run = "0b6488c5791f3afe774d0cec602e0da69fc9d5c5a83ee0f660d87e7f58e43f78c5e25cc7c7da446c0bff1e69a1857e9bfb920d03efc8492f5a2e226a2caa6dad";
+  sha512.doc = "15d704615b7b08a570ede940ecd5dd73a75fa1ee07631b7b9354fada53ca42c87129b63a3c7825a17f37579b099131666cf2d20e81b9c09030eb7bdd8b069ec7";
   hasRunfiles = true;
-  version = "1.5";
+  version = "1.51";
 };
 "quran-de" = {
   stripPrefix = 0;
-  sha512.run = "d7e39e43fa90b425d56b160e046c01b4e3271d6e994c7a3f2bfd3af1bf4dbdf4d4c61e8f0f0d9423a8036a906f8e850980af91148905930e54d919c1c4c84985";
-  sha512.doc = "a42a3e3b349af5f421c8298bc31b927548d7262a2692fb1579718d1a30f8185d2ef89c78b4f2db1ce6caac3a4668c38a2ed618fa7f7572fa21c1f0a70f28cd84";
+  sha512.run = "bcd27ad64c01fae92d91155c918e4880837f657cfe5dd849a8bc137830a8b2bd6eb9942c1764e60f65bde41ce2e4397d755ce621ab83c5c56d181b60042a503d";
+  sha512.doc = "baf460bbda2bc6890585dd21d0f86208501ddfa4443ba0d4552e1748ad44ba578fe78e79928a0c2556eca543089c2802616b9a4f9637c64ace7d01ef30168e39";
   hasRunfiles = true;
-  version = "0.14";
+  version = "0.141";
+};
+"quran-ur" = {
+  stripPrefix = 0;
+  sha512.run = "0a6f214eac72a453050de2e2bac8574bbf746c3abeb528ed08c816633f2ea216a9e08f9be517c4bfa2a43924f5ac1921291c7f598297ac23848568f6ce85ad47";
+  sha512.doc = "9bfbc6ee1896e1586150fd67443626b6808e9d15efa5552e5ad238c3d704868121ab93355a0b170f7bd958992b42b1553006bc2e28ad01bb555735da70ed1fe9";
+  version = "0.1";
 };
 "r_und_s" = {
   stripPrefix = 0;
@@ -23026,11 +23131,11 @@ tl: { # no indentation
 };
 "realhats" = {
   stripPrefix = 0;
-  sha512.run = "bce709d2a41bd3c59bfc18a4d618b16b9c5ea3f8c06e128c6efbbe8d2877e53b9af4de3c7c0e26ee83e0916b137d53130b3f0be5901c04b93048a9fa1d491714";
-  sha512.doc = "7a483a1227548e274486e45bcaec2365654f52637a749639f65d318ed1883e69410e82a6f2779d597577bf09651dd4a92864e848096e3878c41c5ca2e4ab8ca7";
-  sha512.source = "27f27efb79d5e264a6841f78a30dda765e1ba66a0e5d05ee13e193a408945bb21e5e21b696e960ada5ccdf4a5036b94b7451735496e4f3c94c61470ff5954d11";
+  sha512.run = "1340264b7e44e98c356c2c4b71c5b8ddf6488b221858c1a5668bc55fdef5f976eca954cd62d51bcb097f2a58f719c6f96f6a9cc4791283328ab969813186afa8";
+  sha512.doc = "faf01cf9153647bed3ccd282aa4f8370e763bceb2bd43c547d3ed2b1de77fe2e64c4d720cefbb9bee78416521661eb17eeb496b4548bb7b88c5a45d084765e30";
+  sha512.source = "354c3d88971a7d516ef9d0cbf37c40a28e02fb97e99c59590ab7ce12cf8b70a930ee486fc9fa9c94ce9cc52d2ace8a7a183d22b5ba15bb91dae042253462f86a";
   hasRunfiles = true;
-  version = "2.0";
+  version = "3.0";
 };
 "realscripts" = {
   stripPrefix = 0;
@@ -23203,11 +23308,11 @@ tl: { # no indentation
 };
 "resphilosophica" = {
   stripPrefix = 0;
-  sha512.run = "eb54f2cee1e48212a5e7df7554a3669119e9b3481150885aabe02d813abde29ee6179d899150bd5b3ac706f4dd0c6291274db915e14b8310900f73b23ed82bfa";
-  sha512.doc = "62bd9ca297a50a2893d7822352f284948f3a22ebe7980eb1fb92bf83014416834740b6de8d16d7e7abc1809ea4b60ca62e95cce6be51fd69d62710556fd14f43";
-  sha512.source = "a4c20492108c26486726e73735f88221ea3ffaed5d1441324fa3dd76a897379338886bbf76d2920b2bab1cced55b61de092f65b9de822cdbb67e8cf60d174c4e";
+  sha512.run = "0ed9a50305132206585f322ba68fb514e0a4d566fc703a617cc6eda1de23b53820ee45231167f8b81aac826de732763e3c141a9ab65d13fac5d76e92d2101cde";
+  sha512.doc = "30739549cd7295186c10a54232e4ed57d6c2a589acf6f27ee758a40880e7a4178375835662b88bd78bd50ed0f695c71650003ae5ea78c63f5dcbefa15c5dd770";
+  sha512.source = "cfbaa18ff43da9287755c0cb3f218a57f034862ff9a63b3b77bc51e8171afc7c4042ee567230e7d1c263d7f993976bf4c2f3bfc055f0dd759b034d6d42d6df78";
   hasRunfiles = true;
-  version = "1.34";
+  version = "1.35";
 };
 "resumecls" = {
   stripPrefix = 0;
@@ -23305,8 +23410,8 @@ tl: { # no indentation
 };
 "roboto" = {
   stripPrefix = 0;
-  sha512.run = "a6ba0163c1daecb3f8a1fce5c274eb181783c103467cd1e7ca96ceadb218fb30c82389009106b77c2d1aaec779eb96063863d91f7afc8e64956c51288dc56d9c";
-  sha512.doc = "904edc25cf6549216392cf98c85ff767e48c55067cdb91533be3eefaf37b8ffaf471ef605f4739d4ed33d274f0442fe179c6429c1a04130f1c44e4ef5e38afd6";
+  sha512.run = "507a1295f720c47041433239f8e7126498d26413a5db68e33f67026e89ae3a988fecdfd9666606dc668b1bdc83cf35fb246454203dee6a3373406d0ee51fd510";
+  sha512.doc = "ad420bfe6a819d1cc1beb4dcd18a4daf768d24b8b423fd2e6bb4ac17c4bedff96f82a37e00cb32fd1126f37cd41fb54ee0b03bc935977ec7dfb1b476b33b5b6e";
   hasRunfiles = true;
 };
 "robustcommand" = {
@@ -23468,6 +23573,13 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.6";
 };
+"rulerbox" = {
+  stripPrefix = 0;
+  sha512.run = "197588dd36056d6b6e9f7772205cc44e81734cf63dfc83a7c987209df0c2b47f91f460d322df05f123768f3d10d9af8bcdda6619da394fdaf3367be88821a135";
+  sha512.doc = "b4de5828d5602845217726ded4d56ce6f4008a599bb1ddba89745ab39bfc2ba9ed3fcd1f636cff4743252a975a18ba07925f1e78f81fc8cc2ded80a7cf8b74b2";
+  hasRunfiles = true;
+  version = "1.01";
+};
 "rulercompass" = {
   stripPrefix = 0;
   sha512.run = "8f2e8d9a4d61c3c79e3ef29ae554db2696b9c374fe10f59fe2a4baea33c679a0678a95c30ea1d4310662bb5af6a1b02d88db7bb43610545b1ffb39fba19b5001";
@@ -24767,10 +24879,10 @@ tl: { # no indentation
 };
 "spark-otf" = {
   stripPrefix = 0;
-  sha512.run = "14720d738a52cddf35598cffb47903cbc80e1ae454a60bf395e89b1daf097a60e5c48773fac54e7e3289aff85dfde390ce4fe4ea349307fd6a3c8e81ff7f9adc";
-  sha512.doc = "4caeba3d225e3f7e2165fa5b8a68a4feb8449cd4b4170c4667039b17b294b5e1e45c46250aba8b66666fd8730bfad36aa820e071def00ed053051a171e174dcd";
+  sha512.run = "863587da0d6a03267dd36437b112be4a1391537d7186db0f9acae2d5c3721b2a303d7b2ca86d47a619b9265930fb4795f87522498cd34c80d057ef56d1b8daa2";
+  sha512.doc = "2b3a9fab8e29c1fd9bf1b3a3f729d4d728fd22d6dba86aa746febac2eafe59df1afe65f557c9e3c816983eeeab8d798bb4f54712be8f5590706bcc49a2e50199";
   hasRunfiles = true;
-  version = "0.04";
+  version = "0.05";
 };
 "sparklines" = {
   stripPrefix = 0;
@@ -25083,18 +25195,18 @@ tl: { # no indentation
 };
 "stix2-otf" = {
   stripPrefix = 0;
-  sha512.run = "e6601feee43cec80ce65ac29f3b02109dcafb11558caad46701b5e5e694cd9472ad50bb64c591aa8afa36c1937c0c262419210f2f49d2bbdc8096feac04e70a1";
-  sha512.doc = "92c11500c74ce84a1840e0ae51efa0d81109d0460448d37dc6b00eaf90cde38d1c9fa5ea9d7345e5e22d276bf13c35b885f4842713efb195ea7d10ae364a9d4c";
+  sha512.run = "103ecade85ae44948216c901c487b77c29acaec1813d995f79d50497c9b273f312a46709202ff1e450ed45866a306343aaa34c912e556da1496062beadb6bfa7";
+  sha512.doc = "678e183fdfef3a98a2778d7d694cb72682a2b1f44aa3595bc778b0b481f0fbbd60d3c05cc57f64edd78d656cda447b4a27505a71d942c6e63b7d35f31302445b";
   hasRunfiles = true;
-  version = "2.0.0";
+  version = "2.0.1";
 };
 "stix2-type1" = {
   stripPrefix = 0;
-  sha512.run = "fa0edb9f8432b36ac4ea17ea2a14d0a9cc66f3766b8872aab6a52ef78b765c021243b66d6bafdd1cd7ff152ba9f30eaef2660ff8eb5abbbec51069f179f259de";
-  sha512.doc = "8daae38ccdee4cd8cf4b96cb4e93e749103ff59984bdbbb98a855ba499ca98b899b6efc250dbeb9571bb7755ed4c88699d80e2ceffed2563f1da5b2b08ff0b35";
-  sha512.source = "aabdc7c88a239b9a9b467776623ab108c9082269dc390ae70064e44f9c7fb48eef0cc847e5e0f9b84ecc13b6390fc251d1e5088345da88783df603cad554458e";
+  sha512.run = "7358467241a5eec7e62271395554de3a5e0aaafb926c2ecf5dbb2eec8d03b3bf054ec1366490950ca7f5e69e415816e82af3257c4ac87eb7e6a88fba1d35d4af";
+  sha512.doc = "775626a232affb47e39da154da8a4d41f602fe235dfcf840966d5d60a102ae9a6f27b3ad05f3ab63c4a34746866ad076ba83ed9c2ec88f78039b56363e98756a";
+  sha512.source = "83d2c6307bb0f41248d15a9bd18305f9acb7c651839abfdabceba23ab2d22c6ae3162eea803addfda2df05724445ba1a65b73a00dfe3df894783628bab23b170";
   hasRunfiles = true;
-  version = "2.0.0";
+  version = "2.0.0a";
 };
 "stmaryrd" = {
   stripPrefix = 0;
@@ -25532,11 +25644,11 @@ tl: { # no indentation
 };
 "tablvar" = {
   stripPrefix = 0;
-  sha512.run = "70c51d2c5434fc88787c011dfb532b551a9c792724e978a74b285c35b271b6544fb325661238ab966bedf61b9c55c670f2d9ab1ec58f92da655c4df770ee38bb";
-  sha512.doc = "b0615a5ce06687ed7394b582f7429309ffae7e1d0dcf58e062cae794e57a5153aec76a1c6f5aeddc13d4c051babcf9bdffd61fa0bc1e3267d3d06a49b8088c9c";
-  sha512.source = "48312b7b5d25d6041678b1838f3f30ef3db502bfdbcd0833c84a9bb76ffde194773b179fcc2a2eca8e5299db889956ab9357ed6f37424973784d5951b22eddfa";
+  sha512.run = "c1d9758a1649d5b986cd330e5943a22be0045d779c44ed97dc1678bc9892d26a931b76a3e767e8026588eba04911cbe76bda81e4524505dc8808a379795f5bf9";
+  sha512.doc = "3f8d3617b41b8850e41a353b7a3f6195f6a77481c0116fab36f3296436a3380bde8e9a9d77c6c3e0cd08fa92c1ebf3ee78824d3ac253258194079267368a7a73";
+  sha512.source = "3c71b71ff43669f5ce1a0434b6b7f7d40dd4a5c0953c8c8309e7f5deda361055c57a986a301de28a1d7e5e9e9916161bab696200e81d2e84a333ea514e77fd37";
   hasRunfiles = true;
-  version = "1.0";
+  version = "1.1";
 };
 "tabriz-thesis" = {
   stripPrefix = 0;
@@ -25998,9 +26110,10 @@ tl: { # no indentation
 };
 "texdraw" = {
   stripPrefix = 0;
-  sha512.run = "8e2e28ff2eff54155713b1b679268df1abf11b51cee29cbe73de9431c48248a98ce55b51197e4be6c1dcd7412c5c3135436a30adde0f8c636e921f13f3bacc45";
-  sha512.doc = "3093c5756761e7f139ec34230e60c7d5daa37ea9890b83644cfbe3c6251e44fb01d4a84bc02568a258f206c20500fd5139c15efb0999d65233ca55628cc21412";
+  sha512.run = "30cc546b259f93bec3f5d3efea5e73cdf7e34f9f76cac8946d82fff3123abb6f5bc7c70c48987bab24e154c56f6145fef0680b416e7cf2aaa79f5aa673600f59";
+  sha512.doc = "28a7028a28749e2d7c8b5176dd473b749230750fe1ead78a731c9f4a40db299c4bd034be18e0587ab1dd79b6b0802abff19d12fdf44dab5e1a64e26d48185771";
   hasRunfiles = true;
+  version = "v2r3";
 };
 "texfot" = {
   sha512.run = "19b496131b7d68e77e7370a28cf05ab5edd2540027a927750237be0956c8e0fe9773017db5501f1ed31e213b1978aa217973d22ded0315b59cea453f59519bfe";
@@ -26022,7 +26135,7 @@ tl: { # no indentation
 };
 "texinfo" = {
   stripPrefix = 0;
-  sha512.run = "8806b4c39bbbf0ace74ab02578169bff334855e0778a08e7ee4d39c2756b14eac6f561d66a51b6a49a6db232ad0dbbdf2a9e05f58cecfb182d8f7015d87ea122";
+  sha512.run = "e0e392efd79744d2676e34ac5cab7a51ce62ff9dcde5721eb1d0257f0954f399f323eceb941040efbb436139b8c1a43ada167195e9a81c367223a83aa8d842fb";
   hasRunfiles = true;
   version = "5.1";
 };
@@ -26042,8 +26155,8 @@ tl: { # no indentation
   sha512.doc = "c13300d4bfa0a9d97c5b01b82634c854dbf9c4239d9ad320470c8d16eff439b1996ff0d51a72baa5c3080ea027105521bd165198c8fe58f06fe785d130603916";
 };
 "texlive-docindex" = {
-  sha512.run = "4ae66afb4723542c1f2b380c384ad0d044ba9a766e456ff30fd57f04f817d6f9cc1dc0f11c450a13820cb60114f17345269ffea2c55b9aefd0424925eea5e205";
-  sha512.doc = "37a92568839776b825d486a8f0bb71b3826b121e996ef32d69117f7cdc6eec82429809491eb7989adde6e4b8069c0e7ec64ea5b20752c521e152f33d271813de";
+  sha512.run = "a39532f1e9ff7b113dbda1f44a9b6d739e833c9ff23272b0c37666bcd0883435b6045897056434f40c73be724b48b051034a8566023103ba853fc0765006a1b2";
+  sha512.doc = "3e0a08357bc353dc58289398a1d7ce3d65b1f0c5ac5543453cbb48600ac70b9ba08740aea3c5520a6bced80669ad0b3554d70bfb953202a75f619eab1e9258eb";
   hasRunfiles = true;
 };
 "texlive-en" = {
@@ -26081,8 +26194,8 @@ tl: { # no indentation
   sha512.doc = "b5d982cfe9cbb9022b0d35cf583a90148c0add4f898dc86f732f305cd9adf704902851366722d2624f0ceac66d00aab177663160d5ef624331f83d6a717c3505";
 };
 "texlive-scripts" = {
-  sha512.run = "d7689d3b43c016e4a074faeaf35acbd7a121488d6616e73fe24b2d8a36338e9fac589812da57a94cf776b717031462174619bd92283ecb303d98b1a902aa64e1";
-  sha512.doc = "60ec56eed3dc28cb3ace36fe046d7dea2b5ebe1b86f52215b23facc5f035f3a699e3a577eec06b3579bcec8d39ebc5b6db2c3e1cce9ce362ee842363f8bce885";
+  sha512.run = "6fcf8ae83ae85c6f776601b726426a8e1b92124209591840b4d5ce64612f827180cdacc9cf1a9d93529334682b9e06bcb0bf76ca8956f85e02c5c150015c23ed";
+  sha512.doc = "3eee20cb2a084a124ab0aab20f9498669dbdaddee35f032658bbe1f3df6a459e8c69727a796404180906c699e8097761b45348fd701884bc26fe84727a9d9f7f";
   hasRunfiles = true;
 };
 "texlive-sr" = {
@@ -26128,6 +26241,12 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "0.2.0";
 };
+"texonly" = {
+  stripPrefix = 0;
+  sha512.run = "a51d7288abaa3bd03e8f3816eaf2d7f8931340e95e3897ea4a63ae3d251277a78e71ae66b617da6cc81a8100c9ffe64a1c9142369c67d58daf200ab2ed7c9682";
+  sha512.doc = "5f03987ce079f21801f08a7e325a36c6f1065f5cc32ff2dbec7989bdd3a6b3c54ade8f96a71e19553972d3c36454a08b007adf3287a7be7972a8b3ce6961778a";
+  version = "2";
+};
 "texosquery" = {
   sha512.run = "bfe5cbc793a81a9ce3c98ddc94fd217c3b235614394d2f329db4f98ae29ded1757bba5d98997118a2c78cfdf6d774146a7ac6a716b2bce91c876b0387e1aeba2";
   sha512.doc = "2b7cf8dad61829b96a2f17f1063baabd21087ea2526c8d8a6408b4c2e63c8f44be3f318be6d1e198661efe683afbff7055c678e7229a13d3b01e200565caea9d";
@@ -26226,11 +26345,11 @@ tl: { # no indentation
 };
 "textpos" = {
   stripPrefix = 0;
-  sha512.run = "daf46d185793cfe785bfe1bf92a23b2d5971b1a3f5fec1148a89a0ef01777e2bf903f8de605551668489efd691c93dcd0bdd23844272065c1f55ad2fb3b02bdd";
-  sha512.doc = "516cddb99f648aabc959791dd5ed08794a259ce5509596439fdb711d96734acfc6e7b572fc3a2222c8604d2f36dd708f2e0b1d9c0a3d001ee7cf3c6ca71033db";
-  sha512.source = "3c2ee4b19e84b6038cf0353b1da797a0e7aebd7a425b350f3bc52acb9808b04a34a314f9f6b84272afcee1153023eb485049cd76214f62959f739b7d0a0a93d3";
+  sha512.run = "430c373d2c228615ecc9c46c10a99ce5394ff0497e9a375eec3c4e409452e006979501f7d18c5f603055c9ddb57b7c0687cf0a9273761d23aec75ed64c032200";
+  sha512.doc = "5fdd14982f8b783f6b42197fb483eebb62f40c7e6f80648cfe7b7a356ae3fd243b4133a050cd84d2c8893460c15e717a21a70a5e1e0e31d52275f4a206956eb9";
+  sha512.source = "c4afcb5134b7618a9397f40e6e633d126f2803e15783b9ce6a26c82fb21d0ad226d65fa9e90e60ca5a1ccbaaa3a436712ee15d8fd13a6acc5cae7af8150da6cc";
   hasRunfiles = true;
-  version = "1.8";
+  version = "1.9.1";
 };
 "textualicomma" = {
   stripPrefix = 0;
@@ -26301,11 +26420,11 @@ tl: { # no indentation
 };
 "thesis-ekf" = {
   stripPrefix = 0;
-  sha512.run = "7ae46e8df85b6ad7695be47b179a639c00d7e399e42325358e89251f0733bb4fc8896f423f9e34bf086d776955ff09426fe9ac6baa4da4400619587b1d0ca062";
-  sha512.doc = "4b0b8817d79626db6305854c3dae87656c67411e6c353adc9f96efc5532e9c2769bc59146afa6215b91aadb7f97e3c258944aa2b248722997eb6d214c38b73b5";
-  sha512.source = "664362fb2f54e59e5352ff4bb2318c84c27d47482c9fabf0896287b7a8613cab824ea5461f3704d295994d0a7a23b44550d090e7032396bcd9d1af633f16e4f8";
+  sha512.run = "ee4e7a6e73e113334cd6ef392e2530803ace4873eb3c477df1b9de898dffcfbc73a20e466f9137ffb295b247df5ae2c5ab147ae274ef81224a2d1e6d4ec873f1";
+  sha512.doc = "36bbf561af8e75cc4c890b0856a1272be7f24fb24943706d94a3b4b4aceefd5b21f0857665ce800649e425c7e446f89952bb6b3d3b7a25b2dbc6810160d25dc6";
+  sha512.source = "9c1edc9bcf27f0e4186c7a57aac14cfc34b0f1f17c554b93ff6cb0f86e0eeb41af81d6fe105a32d33730ba881952e1fa9f72d2cfd8b8689d4a9a2e8f62edeb41";
   hasRunfiles = true;
-  version = "2.3";
+  version = "3.1";
 };
 "thesis-gwu" = {
   stripPrefix = 0;
@@ -26418,11 +26537,11 @@ tl: { # no indentation
 };
 "thuthesis" = {
   stripPrefix = 0;
-  sha512.run = "0b017d7d8679fa95c4ace2e5a34ef45013eabf81442f3ef34d7529fc8862f69a46b24195bd5d34112f7fc791c472455450a6c7416de5ae9e23465c73802dac1b";
-  sha512.doc = "ac4f243dcb7be699217d29713b134bf1f4316b0de4b1e04b382dee32df01197ad5e0beafc260ead6349d0f3b331452ca40713033c68ed6c485c4b9905c37018f";
-  sha512.source = "7b4c6a5e1621787c1964c3a876146515c55b386565f1f3cc86120cd77058745ce2aba30726808f4367b236969417579adf0e194c532e8f3b138f4ac904fadb11";
+  sha512.run = "c13d916b927b5caadd0b6d7d9b9abe05cb6ccff2eebff4cad0034589ec63eddeb8a7bb19f8280e7f52b7fe4ef651df29fe20f82c0e2b34e3c8c259cb5654ac5f";
+  sha512.doc = "db975be86cdfa84682ca866141e2673bee2cc9650c598057b9ab6e65251a07dbd4f760b9a80104df82661822b2319a1fca9589f568405543fdf5c207fa3560c3";
+  sha512.source = "74c47a6ed23839ede380bcadc4aaa24a526f62b46a92456e0f2c22e125dcfdb1006a0e4d9070247bb65b5096dd573988de9c4c1e6f12cca4cd8f9d553ad137d1";
   hasRunfiles = true;
-  version = "5.4.5";
+  version = "5.5.2";
 };
 "ticket" = {
   stripPrefix = 0;
@@ -26645,11 +26764,11 @@ tl: { # no indentation
 };
 "tikzmark" = {
   stripPrefix = 0;
-  sha512.run = "b9b614194484017463ea1d3976e309efaff5412c241fd0d90222f68a434ef23fbbbea757c83b12925e69cd3ef677a5d9135eef78d1b90393a23f99772509262c";
-  sha512.doc = "d03dd58e819fdfc0795a12d6ed548c2beca00068e5d20d72abec4b599f372dbc0bbfc607bface3397a68f7f6935de8f3c4e6c10928ab473c4214df41b5c6848f";
-  sha512.source = "320d4bc87cca72b256d06bf8d9fa8891062759723145d23556b35bafda4b31798e1372c288446a9d39fb6af687d2f8c383b6eb4a0d80984783b372ed68e3be53";
+  sha512.run = "470bd579472e928b0b0ac362d874abd5859467d1fe696363e09d6fe878f135cb39bfb014bbe53f78bee8e7e5b14c046f90879b1b4cb1d671f3dc98a7db704f07";
+  sha512.doc = "b088a6898d6daab3a4cb4959cf661f863e3802e3481163463fe671f4c744a3fb9a1f0880a3c6e60a65a0c7bce1d9e9ca9fcd882b9911aa35f06916646fe6599e";
+  sha512.source = "532f27397de6672164f93098963651f051d9d196883dd549eef45acb406194b332720cbf6cb89ce4475bad62ba2d098ecf8d9f7d2fa3101bfc40e8af5bf08886";
   hasRunfiles = true;
-  version = "1.6";
+  version = "1.7";
 };
 "tikzmarmots" = {
   stripPrefix = 0;
@@ -26994,11 +27113,11 @@ tl: { # no indentation
 };
 "toptesi" = {
   stripPrefix = 0;
-  sha512.run = "4e6338483c0488d0f7e5902998f99fe0de88a7a03c971956d062eb14607674c9d322421df4abec0a2c1ce6d9dbaa8aa255c7e9b807c12f39cfc1d6ce01b5ab3a";
-  sha512.doc = "bbf551d2649e86a88ff4b234f05477bc53bc76bd26635c044ffe66feb38c3c0c3c83e7624814f3443253df38a01128df90d2e313adcf85efa624ecc404b15a73";
-  sha512.source = "0b634b76e30d17141e07d42e439a88eb24d40b1b2ae6151f15a7b61c4c6c7e08e21159a2460f6bc7e6cffaa9be82dbda420a0d1551f35b7f0636a34f6039e42e";
+  sha512.run = "dded3f6d9b21dce2d8543a1671c9a585b14db2b4033706b3f6376f988866db907a14ecd29b75c99f70cc68673810c30dda6bbbbc2f765f96734e439e73e2976e";
+  sha512.doc = "943ec8e52419850f89204b88546edf909cf99ecc8edd1d1dd8db0729560f883e14c542b829753633bebfb1b8926e9ba1afe3f4812570b55855604121e3096a74";
+  sha512.source = "b733ad4bc273ab093cf6b61d2a9c5b14fc8139e4d4a8188de031f33375ed3326e20db8377401e588cd5ed4f45a5426d97a69ad5e5090f4471bb85e342815e044";
   hasRunfiles = true;
-  version = "6.2.09";
+  version = "6.3.04";
 };
 "totcount" = {
   stripPrefix = 0;
@@ -27414,11 +27533,11 @@ tl: { # no indentation
 };
 "uantwerpendocs" = {
   stripPrefix = 0;
-  sha512.run = "3e68ebd8c69898f98aa489e9e55c0c4362f0ebb3d9bc088bd4da8bc26d19c1911ba1a208d6998d5922f674c9468ba932a335e3a31d93d7d187b6e438389d24a0";
-  sha512.doc = "e39aa1b6c9443c1ba66582d925b9122e6367329d477ea0a68bbe70e17ce81d23a84e32892189ebb2c9ecf55b6a075c63afb5f7d4c7b516bbceda7d6b03d10839";
-  sha512.source = "923cc8aa3f2f422511ca93868a8e9795dfaaa5363e11fd9da0d7ea68c3173c9baf2ef9feb754cf263be531a3654755e5dea69c169d59510fbe7d2c3cb3fa2f9f";
+  sha512.run = "93c494ac45f8713cdff15e03b5f17388041ecf569eea304966da980d413d542d72af79ce86a57686e790ac527c5c6e562a93b9612c03438aa7ea1acb3fe7af92";
+  sha512.doc = "94a6b8beddfa2b625fce0f75cbab43ae4fafa7cd7c5dd0568cbe46cc1a7b0218c74c5575d116c8e085bc0fddb62db0596635d549251a760ef93d93b662d40982";
+  sha512.source = "76725a1498c86eaf6e585a1269b737601136337770f304d598762aa7f354a478b70849b1a98ba8bdae71c81fbf0db372c275f95396463316dbb5a9631b068b20";
   hasRunfiles = true;
-  version = "2.3";
+  version = "2.4";
 };
 "uassign" = {
   stripPrefix = 0;
@@ -27565,11 +27684,11 @@ tl: { # no indentation
 };
 "ulthese" = {
   stripPrefix = 0;
-  sha512.run = "f9deb1c8debcb02e0604f86c5ccff6ff01b00cd8602cdc4e09b2ef014b31242d3f25022045d751602e6a96181bd5671b362e2e90ec6416c03f8582c081e70803";
-  sha512.doc = "5a947ac3eaf12ae39f12311f85a28eaa34767baa2004db4a26981d4f79cc1d47b2f8094b866b548f12677b1984127a746659af579f45199f6bc829018e695688";
-  sha512.source = "01df5161afd917d78ab8230cc5dd1dc503f64888f131bda4ad1edbbe62a7b5217295965bf9e34d372dffbd399653da017019962f3576efa841caea90587e3b87";
+  sha512.run = "d9b1228e4fe2f425a6c0b31695283a07092d4fe5bed1eeb2ba63eeba702fb07235faa9f5b3b443a8373b719d0e82dd03f5e3e691911c7a0922e1ae335ff10227";
+  sha512.doc = "1f93ca717472f2f894bdb413fbda7d3b40bb86742f470c1049a18dc141717475475e2ebba46923108db30f8a15d04da649c3d8840a3579b016c72334895080aa";
+  sha512.source = "c9212c8cbeeadc87fdb1e5573d48eee6997e2827b53f6a1cabc33f358f47b5589dcb785fd6597adfcfa55cd3d8c0e370f84733acb183ab95a136dcab8ff1032b";
   hasRunfiles = true;
-  version = "5.1";
+  version = "5.2";
 };
 "umbclegislation" = {
   stripPrefix = 0;
@@ -28356,8 +28475,8 @@ tl: { # no indentation
 };
 "windycity" = {
   stripPrefix = 0;
-  sha512.run = "a52235aac7be79b9f24ffa579644cc937400fead14eaf3031c4ac7fae7e6f7276957e3c8d5b6af9b0666e7a0313338f9cfe17ff774bb52b4ea4bcdbf89efafad";
-  sha512.doc = "ee61368fea35067234c4a5377e521d80e15652237b72cd4485a4e775d3ea80337bcc565c265e450fd3cd060d5e418d09564531fad87281954b2c24167b9661de";
+  sha512.run = "fc2156b9e70dbf061dbcb11a10f530ced73334fd205a7ad155de136348ccc710c612469b8e269a5f491ce3f866b9329720ea9263a78ee668d46f6e18aa9fa3b3";
+  sha512.doc = "6523801f17db75975c6d70cdd37e502454abc9136075d50da5e16c0a7870f74b61ad9cc200343936db7bca591104167f8197d086024e38f0392334afc52744fe";
   hasRunfiles = true;
 };
 "withargs" = {
@@ -28611,11 +28730,11 @@ tl: { # no indentation
 };
 "xepersian" = {
   stripPrefix = 0;
-  sha512.run = "74ccc34303e16136c9dbebef4cc47983dc929035198b9464c4e298c9b33617b9214ca5e2de36133a018a8e92086afb7bd15da570a66cbf3060778ba228ccc263";
-  sha512.doc = "75d3115e8be71e2bfe40a88f149a50ceafa0584fd929908dc9dacf3878b1708f83821ccecadf63e7ee98dbe5c8e82e46b9dabdf79c839130533148b3064556b2";
-  sha512.source = "7ddf0f3a20fee82155436424f269ba86718574caf7899e829794f130f0eea848283bb81ea5fa645f50ca12fe8bf11237e1e5090e43d60b3b35b7fe518feaefe2";
+  sha512.run = "dbfc141ebfe828e6d2f331cb8841f712ac3577558c028df9af819a240791c35e157f9c03dfc3cf4a6b654411485ba14afee97a0d45d2393e5067b2fe3ae556f7";
+  sha512.doc = "ae6c252024b947c9d4cb1192ca61e55aac9bac10c0c737a29794cca2d291f90d6cc56c8e52bb338b2f6f0d27d2bb335adff38d0d792aab8a6d76e1ff11344611";
+  sha512.source = "6f1fe402b7af2531d6a04ad291752058391c3f437dc3c6bf2256ebbf570bce64e6c341b369ac6d5fe024d7eb28fb31592bc2571699c651e0096b3d70a13ee6b3";
   hasRunfiles = true;
-  version = "22.6";
+  version = "22.7";
 };
 "xesearch" = {
   stripPrefix = 0;
