From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-bin: 45.0.2 -> 46.0
Date: Tue, 26 Apr 2016 13:46:36 +0000
Message-ID: <15008.patch.097e9d20fbec@nixpkgs.nixlore.dev>
In-Reply-To: <15008@nixpkgs.nixlore.dev>
References: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008/commits/097e9d20fbecb0f731faeaecb858efe6fdf45aca
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/default.nix          |   6 +-
 .../browsers/firefox-bin/sources.nix          | 362 +++++++++---------
 2 files changed, 185 insertions(+), 183 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 152089286b48..b81bf67b4b9c 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -13,7 +13,8 @@
 , glibc
 , gst_plugins_base
 , gstreamer
-, gtk
+, gtk2
+, gtk3
 , libX11
 , libXScrnSaver
 , libXcomposite
@@ -85,7 +86,8 @@ stdenv.mkDerivation {
       glibc
       gst_plugins_base
       gstreamer
-      gtk
+      gtk2
+      gtk3
       libX11
       libXScrnSaver
       libXcomposite
diff --git a/pkgs/applications/networking/browsers/firefox-bin/sources.nix b/pkgs/applications/networking/browsers/firefox-bin/sources.nix
index 883b2abf44ac..b2e1d96de5f1 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/sources.nix
@@ -4,187 +4,187 @@
 # ruby generate_sources.rb > sources.nix
 
 {
-  version = "45.0.2";
+  version = "46.0";
   sources = [
-    { locale = "ach"; arch = "linux-i686"; sha256 = "3e925e9594f84e6bce3f24fa0a1207ec584818df4815ae04a6c882644e2f7cc6"; }
-    { locale = "ach"; arch = "linux-x86_64"; sha256 = "c960352a5288f09752ff76440278e76700a1921109f0976b4d922ceeedec8e9c"; }
-    { locale = "af"; arch = "linux-i686"; sha256 = "3067a999cc678fe225c11288ed5659a251f237e098903b2cf6f23bdbceb70a9f"; }
-    { locale = "af"; arch = "linux-x86_64"; sha256 = "f329f7f3e15cd90263d70269c946f83bca01384618a59d590ca371930e7b1939"; }
-    { locale = "an"; arch = "linux-i686"; sha256 = "564ba48104a2db7709e4b9b25cf8d2853ef8a2b919a14030d7cc59751ac8ab8c"; }
-    { locale = "an"; arch = "linux-x86_64"; sha256 = "c2628a079e4c601d54c869d3b13ec1a772353885b29a63559aa544d5f48d4873"; }
-    { locale = "ar"; arch = "linux-i686"; sha256 = "3097a13c59a324f3f9b7504b4941b1846cfbd5593c91597a2475fe87efbb61f7"; }
-    { locale = "ar"; arch = "linux-x86_64"; sha256 = "b5778932fb122de9f7070393b4ae98e190e648857c94096a495e021a3c956a04"; }
-    { locale = "as"; arch = "linux-i686"; sha256 = "b6751bdaf612b8a975122812db0e7641eb5932e6c13879d7b48f2b7f5e8a2c6a"; }
-    { locale = "as"; arch = "linux-x86_64"; sha256 = "6501b0e3c4c55eef08e94dcd6f5fab70d01f88e57630f5a999279286fc9b1058"; }
-    { locale = "ast"; arch = "linux-i686"; sha256 = "40b5f29d2a818e60d5ed1ef2f37ed5a65bf52b9138b2e4fd1c110b404fbf3910"; }
-    { locale = "ast"; arch = "linux-x86_64"; sha256 = "6f9e6266d790784d57cab715d8d6fa5e648ec20287c8d6ad746972e284f5558b"; }
-    { locale = "az"; arch = "linux-i686"; sha256 = "005ca6c0184a9c5a2eee8d49b00782872abbe202c70654d856fd519ce62ea47a"; }
-    { locale = "az"; arch = "linux-x86_64"; sha256 = "32d5179de71be41b855d0454004e43d336289a6fe4967e869d0b9fb42fe2fe71"; }
-    { locale = "be"; arch = "linux-i686"; sha256 = "0fadc3acdd104cc171a18c74e11e853a9a322017f3f63b79712dc6628246630c"; }
-    { locale = "be"; arch = "linux-x86_64"; sha256 = "3fe751e0c702fc8a03f63cba1d1f2e0897b2f729c1b607f68f9934926a3343d8"; }
-    { locale = "bg"; arch = "linux-i686"; sha256 = "80c49634c1b0acb2ee533ddd6581845270f05a3406cd7b41bf5962182166c000"; }
-    { locale = "bg"; arch = "linux-x86_64"; sha256 = "12e74f5a3b8500f18126e305d49cf26290fb145d62d888bd00fd44b412dec105"; }
-    { locale = "bn-BD"; arch = "linux-i686"; sha256 = "22511d1c27f3876bbe7c4e791accdfa205e05cd3fc4143070f8e1e75521fa12e"; }
-    { locale = "bn-BD"; arch = "linux-x86_64"; sha256 = "239e59d26a842efd2ec61dcca73f7b6aadca6d4bb969e7447bf8ef2ed880a77c"; }
-    { locale = "bn-IN"; arch = "linux-i686"; sha256 = "72f72e6528c5d9e373e21065eba623cbbfc6c82e73db0df3581a1ffebe664cbd"; }
-    { locale = "bn-IN"; arch = "linux-x86_64"; sha256 = "580564e4a1e249a7cb6c83736343af43f903df82a97f8d2e19bd749e01867339"; }
-    { locale = "br"; arch = "linux-i686"; sha256 = "1dbc1d60e99812077b1b43a6f294e9c834db5b08ad67976290a5ea6f07d44c05"; }
-    { locale = "br"; arch = "linux-x86_64"; sha256 = "2c6524b05b9ab8da113066de6d6380cad29b681921c03486618dd2b6d10ca1ae"; }
-    { locale = "bs"; arch = "linux-i686"; sha256 = "11b706f2621a8026e10de074f0cbcb6bab4a7b0a17d144640c8296ea35e92c95"; }
-    { locale = "bs"; arch = "linux-x86_64"; sha256 = "e4ff831c617918c52b3b2a9e69a1f35f8b3e825f407cf6729d7e2b479860de29"; }
-    { locale = "ca"; arch = "linux-i686"; sha256 = "1c2aefd0ab56bcfd619705aba70018873581c7482307c32842ffdb68ce441f10"; }
-    { locale = "ca"; arch = "linux-x86_64"; sha256 = "47ab6aa2c474b9b04f246822c471548b2452559d04e4ec8cc099f3686729d285"; }
-    { locale = "cs"; arch = "linux-i686"; sha256 = "f2c4028d562148ad39390853d388ed0617419e97bda55a0c6c47bf0e94145446"; }
-    { locale = "cs"; arch = "linux-x86_64"; sha256 = "28d6eb534884b2c05afe87981b894c790fe57508b3e866cdcf341e1f9c51080c"; }
-    { locale = "cy"; arch = "linux-i686"; sha256 = "684b11673d16778961115b990734888975267c3c253a8081519e53ae95df5798"; }
-    { locale = "cy"; arch = "linux-x86_64"; sha256 = "d17294841995094d6395a4e65d50e5382e845d59e5949c952e96f4fe739d9bc4"; }
-    { locale = "da"; arch = "linux-i686"; sha256 = "4f2d29d52968c1b7a96af37beeee7150504bd3c32c4178a814ab0c4f86fe9644"; }
-    { locale = "da"; arch = "linux-x86_64"; sha256 = "65d01baab9e71a5a3d92124dbcc44c158277b273e8b6bcb302f853f61babde71"; }
-    { locale = "de"; arch = "linux-i686"; sha256 = "55af9ad39962559a48720c65f66d3bbab037ff30e777439428e2467a4559f039"; }
-    { locale = "de"; arch = "linux-x86_64"; sha256 = "835ea2e3757beb74c939296aa3d00092ff3f9d6d8805b64a267bcde28de0cb94"; }
-    { locale = "dsb"; arch = "linux-i686"; sha256 = "5b419a8f5e03257718237249be9c76eee759e46147d154bf994774139bb56be8"; }
-    { locale = "dsb"; arch = "linux-x86_64"; sha256 = "90d5dae350d65c6db8b156764ccdffe0f9951be29339a68db22018840c2247c1"; }
-    { locale = "el"; arch = "linux-i686"; sha256 = "77cc23059dc3b2956f3caf5802091ba48c4a42f5d86066f06282f82cb00845b7"; }
-    { locale = "el"; arch = "linux-x86_64"; sha256 = "daa2180f15708ec07902b639fe30cdb9c2c230622a92011e1065d24b706bbc62"; }
-    { locale = "en-GB"; arch = "linux-i686"; sha256 = "15b084bfeac2e49a0d40b37a890321500eede1bed2edaa95cf3bba8981bb6a08"; }
-    { locale = "en-GB"; arch = "linux-x86_64"; sha256 = "c5d17b6386dcae9cf88b2d80b38e921646936f253616104bec5a2fbb58d25fbd"; }
-    { locale = "en-US"; arch = "linux-i686"; sha256 = "6ef1fb2322cf448afe2c09b008eb2bab0c2efa94378b2ae9889bf83ac6f779af"; }
-    { locale = "en-US"; arch = "linux-x86_64"; sha256 = "4068eb3eb07e9798ddc1449186a1c60196bb6051ca7217f6bcee5da21e41c6c5"; }
-    { locale = "en-ZA"; arch = "linux-i686"; sha256 = "4a61661b05ddd62f9e28ada0b39fe1a81cb5d737fa50d636561f79ec324e689c"; }
-    { locale = "en-ZA"; arch = "linux-x86_64"; sha256 = "ddc551e2d8d0c50ba268ba1e8fd9ecbe52e05b0de0d1bb586045206a9e745a7a"; }
-    { locale = "eo"; arch = "linux-i686"; sha256 = "236a9b6b632d1f30d63989f03783288eb8c1f144cae80b4549c0eded5dd95f1f"; }
-    { locale = "eo"; arch = "linux-x86_64"; sha256 = "0f3a07a470e146891326ac36aa38b58018a4aa9ae668c8bbedc3b95c28d3fcb4"; }
-    { locale = "es-AR"; arch = "linux-i686"; sha256 = "6feb23d97fa5a2356365d5779c18af5fc2a00b0e91c92a5127f4d576f916f7a1"; }
-    { locale = "es-AR"; arch = "linux-x86_64"; sha256 = "5e2afba4834e6c44e8717090b832c76dfb5303617bc466be5299d579e9b298dc"; }
-    { locale = "es-CL"; arch = "linux-i686"; sha256 = "3734590f319e8e281938dae65ad2e6fd7496c0c480123a6a819b3bb5d1489c69"; }
-    { locale = "es-CL"; arch = "linux-x86_64"; sha256 = "e0fcfccfe80dcc71a7d527539e42acfc6d6786a9e8491b426aab7fc3789c8cb6"; }
-    { locale = "es-ES"; arch = "linux-i686"; sha256 = "126cf64e6f7754fe0ff8a97499ccd528896ad3bbd89296271609092ade68524a"; }
-    { locale = "es-ES"; arch = "linux-x86_64"; sha256 = "c8dbda78bffec09d401b39b76d9684a03f47102955d04604cfc2e7ddb0315f2f"; }
-    { locale = "es-MX"; arch = "linux-i686"; sha256 = "8f116ccad3093783476a60ea605e324b0046b84b59c9f858dc080d2e275cac51"; }
-    { locale = "es-MX"; arch = "linux-x86_64"; sha256 = "e6a9c775983e310d3ed8a98530860ce19e7a78df16dffb95e4735007fcf82a57"; }
-    { locale = "et"; arch = "linux-i686"; sha256 = "1b2b205731ce638823bd448b3d90e919d13e24b9b92e25eebef3766bac3e8330"; }
-    { locale = "et"; arch = "linux-x86_64"; sha256 = "97ecc57e21229d46d9d152d7821e860f3f2a53c10eda7caeb865af1919c6a0fe"; }
-    { locale = "eu"; arch = "linux-i686"; sha256 = "5f0e7875993532ad234fe7af2a191619e308be726ed6ae8be01afc79f8c5f3c8"; }
-    { locale = "eu"; arch = "linux-x86_64"; sha256 = "bf2a52f3fce8ff4142cb1346cb5ce0f8b51959755698377db0807bc1e87e01eb"; }
-    { locale = "fa"; arch = "linux-i686"; sha256 = "12d593a12a0fcfcd720a6a5324b349c139f6e6759b111dab869e851241736e28"; }
-    { locale = "fa"; arch = "linux-x86_64"; sha256 = "29cb4531e485af7dae2a45a1b9a0620292eaa2764b4cd24504bce0e54c8b71ae"; }
-    { locale = "ff"; arch = "linux-i686"; sha256 = "d67f9937780713ed4c130713239254a1e0d3918f2d2f528b74651b413e281cbf"; }
-    { locale = "ff"; arch = "linux-x86_64"; sha256 = "140b199b0ce0a32fcf363946c942d733b587d9569c75f2dbab19161385f12d9b"; }
-    { locale = "fi"; arch = "linux-i686"; sha256 = "586346c2bc47b1b2693d03e4f2fe3b36de00966244120272426c597b94044595"; }
-    { locale = "fi"; arch = "linux-x86_64"; sha256 = "160d0036392cb38de1a7e15ba9d0d1acf0538ff1b575ab1d1df11d187c5ac74d"; }
-    { locale = "fr"; arch = "linux-i686"; sha256 = "f33b267d223d704beef813d0c7c8ab534152373435ef04db3b039ad56b02c556"; }
-    { locale = "fr"; arch = "linux-x86_64"; sha256 = "c141b154d5c56eefd94bfe7e391d0fa4027cee6685820e8be304c801d7064c65"; }
-    { locale = "fy-NL"; arch = "linux-i686"; sha256 = "2fff2f173cf6008b7bc17cad2ce16a43901f8484f3eb2700368acd64f98f075b"; }
-    { locale = "fy-NL"; arch = "linux-x86_64"; sha256 = "88227c796a82290c27b97cb27d8f606f1982115eb5724fe4a6169056ac000816"; }
-    { locale = "ga-IE"; arch = "linux-i686"; sha256 = "f9deacaf81e46267fd1d7297149e9f7e330bc2a58981cd65857c6add5eef6402"; }
-    { locale = "ga-IE"; arch = "linux-x86_64"; sha256 = "c376d517de3aad4152c0d5dceb8ef1a2deef1213e568404f06163f9d4adbe777"; }
-    { locale = "gd"; arch = "linux-i686"; sha256 = "f4f11f104fe964196e1588b1cddf5a43c5a8591d41ec7baf365264562240d5be"; }
-    { locale = "gd"; arch = "linux-x86_64"; sha256 = "40993cbe7c6a42c467868e8cd60eb67aa8d0b7357617f5babb415cc3ffd608e9"; }
-    { locale = "gl"; arch = "linux-i686"; sha256 = "23c4a4a47fe7150c70f8489921b756ada22e45140e01d6817f9145de32b4d35a"; }
-    { locale = "gl"; arch = "linux-x86_64"; sha256 = "d3fa81ba627c6e75fea42715d8dc4c5fdbed841429a0493081f915623ad603c4"; }
-    { locale = "gn"; arch = "linux-i686"; sha256 = "ebbf6f05f6b61a6ecb7f5c91ca4a6b87824edced41777fe35293b5ba6836a6cf"; }
-    { locale = "gn"; arch = "linux-x86_64"; sha256 = "d9917c8dc1d236e569d040db1512872ce145af934ee3fad7a7e2d5a9a845a856"; }
-    { locale = "gu-IN"; arch = "linux-i686"; sha256 = "598f3feaa412fa85619fd60ca1a48b2a691867d8aab92b39d98d12a3ebee2253"; }
-    { locale = "gu-IN"; arch = "linux-x86_64"; sha256 = "f238f84dcc0f41f99073aa4c7bff1fd2dc5f896fb1b9cae00d9d21d199383879"; }
-    { locale = "he"; arch = "linux-i686"; sha256 = "22aacab2263a799f5503e6d73d76c6c7e8c3f2d39d9a8945d7e062e4078f4eea"; }
-    { locale = "he"; arch = "linux-x86_64"; sha256 = "6288418353ab0d51ba8b7a02a302e68dc3b26e5565cb14e50316e5300cb2f696"; }
-    { locale = "hi-IN"; arch = "linux-i686"; sha256 = "2ee18b7653f9edf926ff7927d24c04e9aba503174b4fa773a136fd3e29a256db"; }
-    { locale = "hi-IN"; arch = "linux-x86_64"; sha256 = "3f18f821cbc4781a9e6d84e54e0a70e2cdd18bcb61342922b1402a3eabb75839"; }
-    { locale = "hr"; arch = "linux-i686"; sha256 = "c8633fb837adf08b257d19b88e9e5d35c2b24a658da7088a3902b4b9b833e7dd"; }
-    { locale = "hr"; arch = "linux-x86_64"; sha256 = "714fcde1e42db06a9083946bb929a182891aadfd249bf5b63aa7f6ca744bcf0b"; }
-    { locale = "hsb"; arch = "linux-i686"; sha256 = "7f86d45ceb3f551b5b371047bbcccf9a75fe2f99df632b42d838419ee0c6d757"; }
-    { locale = "hsb"; arch = "linux-x86_64"; sha256 = "add010dbfe8a842c16a8dceb019675e04acb7b8de6d952d4b4faa2a368d37f1d"; }
-    { locale = "hu"; arch = "linux-i686"; sha256 = "cc994b9cfb60517062ce3570839b5e76def0a385b4e8793156d6a4719dd707b3"; }
-    { locale = "hu"; arch = "linux-x86_64"; sha256 = "a36d229286d5422dd15d5e0f33e7fb99f6ddff3db4efabc3be244fa26c7bd24d"; }
-    { locale = "hy-AM"; arch = "linux-i686"; sha256 = "508a5d85df7508c453a991e4a9679b31270da70983607cd9d127a8e432728a3c"; }
-    { locale = "hy-AM"; arch = "linux-x86_64"; sha256 = "e21375aa7d5351a841ba05c8b0d921af1f334d37f714ed3c4303e90b5d4e34aa"; }
-    { locale = "id"; arch = "linux-i686"; sha256 = "58d7e3a898f5ae05bc7b0e99e83d8a39a7f5f935a086081af4a9d7ea98b927a3"; }
-    { locale = "id"; arch = "linux-x86_64"; sha256 = "c4b803b519780a0fd5a43fd23a3aef81d4197e860ad8e2908c5ddf2b76f538c3"; }
-    { locale = "is"; arch = "linux-i686"; sha256 = "a9fd41eb35ed7430915d9b09807555af1d8d81f5520deb4aae58e38edf3ca11a"; }
-    { locale = "is"; arch = "linux-x86_64"; sha256 = "74c6a4183f32043fcb6a3b52c71e8a23b36fc1381caff0dae8366cd80af391dc"; }
-    { locale = "it"; arch = "linux-i686"; sha256 = "b6d615f519b7664acb335a305d99bd6c6eb7db98eb29c7957b073fbeb468d63a"; }
-    { locale = "it"; arch = "linux-x86_64"; sha256 = "f65370cd57b1a885169447cc0b879dde715c58309db49f6c268db5113952a05f"; }
-    { locale = "ja"; arch = "linux-i686"; sha256 = "1b3766bd19c8841922cbe1e3a8144d9efe5ab4a3c9b2fe216811caff54607704"; }
-    { locale = "ja"; arch = "linux-x86_64"; sha256 = "68e14f495852e023534bce66626287621a7155464fd56bbe41b38b5bc7305341"; }
-    { locale = "kk"; arch = "linux-i686"; sha256 = "4a72592497d392d4f749733eeaa7964a95fcc3de007127ec198ac86f6a266382"; }
-    { locale = "kk"; arch = "linux-x86_64"; sha256 = "9d6333875c11425a467a32ebf649b7577462920592155ed54ec6130ce76073a0"; }
-    { locale = "km"; arch = "linux-i686"; sha256 = "e380caedd69287569274115aa4cee7b8d2187050d9f65a10ae36c9d48fd1d007"; }
-    { locale = "km"; arch = "linux-x86_64"; sha256 = "95794fa36975d732987012d406770710985c270c8f4e4c99407711d16279d941"; }
-    { locale = "kn"; arch = "linux-i686"; sha256 = "b0cd3f0c6da99b3e86ec4b08b962abb0d823329460e87761733db5d7987f1e5d"; }
-    { locale = "kn"; arch = "linux-x86_64"; sha256 = "47399283f7b395c5079b592c83a93487a17a2cab0e68d35c54aa6e5e647d2c66"; }
-    { locale = "ko"; arch = "linux-i686"; sha256 = "5f9b1c691d9c9a99dd280e3fff8df813aeeefe42ce5273ddf2848352bfde44f6"; }
-    { locale = "ko"; arch = "linux-x86_64"; sha256 = "360c82f93b7f529173f9259a4f475595d0ec4dc4b63b6ac46785bccd549e3dbd"; }
-    { locale = "lij"; arch = "linux-i686"; sha256 = "29f2d93c1f6695c22d4e766ee049bbe4f6fb034e22c12be407062db3deb0805c"; }
-    { locale = "lij"; arch = "linux-x86_64"; sha256 = "c47c6e13b44b8560487f39c6f668fc03ea42bf848fcb9926cf8e0e0014218fc3"; }
-    { locale = "lt"; arch = "linux-i686"; sha256 = "5915cf516690de51021eeccc66cce8142fee7882efd7add7a0bfaa5b04d65dbf"; }
-    { locale = "lt"; arch = "linux-x86_64"; sha256 = "04673232b52aae6b34b87b6a2638ad653a4e81430d21998919a56dbde10febd7"; }
-    { locale = "lv"; arch = "linux-i686"; sha256 = "6648a4a4b8be23ed6fb64efc0bb3e49c1807b5408d2df19d45a3b098b9bb605d"; }
-    { locale = "lv"; arch = "linux-x86_64"; sha256 = "769020e490b9b74608cbbb319254694f7a32c62b6397ff8c563fa27a33cbe16b"; }
-    { locale = "mai"; arch = "linux-i686"; sha256 = "5646fac52682c1053e7b58fa0b13fcf74c8b79e344ffa3a9614fa2509ef2b38d"; }
-    { locale = "mai"; arch = "linux-x86_64"; sha256 = "eb5db15e6584a5272d9c496d29ce4f500811ed4b49277b93ae432498aef80d0f"; }
-    { locale = "mk"; arch = "linux-i686"; sha256 = "8430792262871155bf07b652c5f8ae5408b0bb16fd9e6548010e86b2a1d604d0"; }
-    { locale = "mk"; arch = "linux-x86_64"; sha256 = "273812699d47c99f20d18fdcf547cd9c5386a4d8049dcb93e34c0303a9aae7a5"; }
-    { locale = "ml"; arch = "linux-i686"; sha256 = "bc3b9905214fde7623aa5567f6a6792b2c5cb32fde1172ad60b108a42a372c24"; }
-    { locale = "ml"; arch = "linux-x86_64"; sha256 = "0e21ef50fd3ecb301d0a62baf3e084723c0cc05c3a9569ce08ccf2698f40a526"; }
-    { locale = "mr"; arch = "linux-i686"; sha256 = "fb83926aa70735befc1c8c79c950a9dbb01344dfceff82aefa7640e79f659139"; }
-    { locale = "mr"; arch = "linux-x86_64"; sha256 = "ae6622f7cb9261985d8cc0bf06af9a51d7d8b391386aded9bf07576be60c5f12"; }
-    { locale = "ms"; arch = "linux-i686"; sha256 = "16b35b29882238095475719a4f8cecd5e49a8e50bfe5c2b943c604274cfb02ae"; }
-    { locale = "ms"; arch = "linux-x86_64"; sha256 = "04e390cdeabc686eee093ae2280628375b706c2b09b9aa29e788bc1663b21ad0"; }
-    { locale = "nb-NO"; arch = "linux-i686"; sha256 = "b3b931e5a38fc71aee2dc2290adb600b0d8e56923c30c748bacbbf527e2e8960"; }
-    { locale = "nb-NO"; arch = "linux-x86_64"; sha256 = "4d3c6f639e8c6579c525c6e8c5bd036b3c6abe0e2d14ee0596ac207b3f291f84"; }
-    { locale = "nl"; arch = "linux-i686"; sha256 = "40cc8d419bc536e2826766dbd9b3e58bb98730ed38926387bcadcc5b30c8b742"; }
-    { locale = "nl"; arch = "linux-x86_64"; sha256 = "4595b76ab812dd9ed16405d0863225c0d6f40dd70a96baee2632a5f8e4d2aab5"; }
-    { locale = "nn-NO"; arch = "linux-i686"; sha256 = "8cad1d60633dfb059c4e29b3a226397822ed10938909dd783b9b8c7bac0e8866"; }
-    { locale = "nn-NO"; arch = "linux-x86_64"; sha256 = "d0ac3c7ff26c4747222f2d7a1d5b4b69a861dee261ad338ed88ab8b35cf44ffc"; }
-    { locale = "or"; arch = "linux-i686"; sha256 = "b05473429fb2b844d96ee88108891e5cdc13c56526017ff6db1909ff60dbe1b5"; }
-    { locale = "or"; arch = "linux-x86_64"; sha256 = "406816e487831cd9a928fd9c140290f53d4a9575024adf71e1565d24e573abdc"; }
-    { locale = "pa-IN"; arch = "linux-i686"; sha256 = "beb60cd44b31c3c1ebfae25efb17d78d001f0009bb5a8304e319791ae535daa0"; }
-    { locale = "pa-IN"; arch = "linux-x86_64"; sha256 = "1abab6f91bd2ff22cd6d9075bcb83ddf6a190291997e5d379eff53fc10fd8c5e"; }
-    { locale = "pl"; arch = "linux-i686"; sha256 = "65ceeb5cfeaa7d2c246ba3d152ea1fb892a7d50eafd46da2f41d7ec0a4efa759"; }
-    { locale = "pl"; arch = "linux-x86_64"; sha256 = "d3565007522b0e3a4de15b913c8f1c9421d1d9614fa4f2d6657a4af730f26c87"; }
-    { locale = "pt-BR"; arch = "linux-i686"; sha256 = "7a0593b15eac64c1261e413f4a22ca2cbb5f489530ae72a637de9bc0de99f2be"; }
-    { locale = "pt-BR"; arch = "linux-x86_64"; sha256 = "243c12ea35617336d307d8040d1bee1a1827f3c8815e78185e5d5f8c2b58a5d6"; }
-    { locale = "pt-PT"; arch = "linux-i686"; sha256 = "ed06f6d30204728089609114c5d08a8b2346ca024d6e5743179d0f2f0da753bf"; }
-    { locale = "pt-PT"; arch = "linux-x86_64"; sha256 = "65cf06f13ce3930b4c6b645e0fa442003d41a3ff99d4ff6ad06039c806bf9815"; }
-    { locale = "rm"; arch = "linux-i686"; sha256 = "5b230c43a6b56c4052e054d117c2c80450b36d52b166ac3a9c9e3d13b336e44b"; }
-    { locale = "rm"; arch = "linux-x86_64"; sha256 = "341495282263ce7293350c3623d25a6fc7952429bbc36316687be402831c4376"; }
-    { locale = "ro"; arch = "linux-i686"; sha256 = "12940db350559cc1ef5dd148f2fd34cb4f445fbd1928d0d8dac6e57b0186e08e"; }
-    { locale = "ro"; arch = "linux-x86_64"; sha256 = "a53c18fcf239dce6a49a44bbb42a210b6161f5d21e64e9e33096e36b7a187bf2"; }
-    { locale = "ru"; arch = "linux-i686"; sha256 = "823ecb8bb5b772e896b51bf23ac1fa271b02c1abba9fb4c679c687586047db0b"; }
-    { locale = "ru"; arch = "linux-x86_64"; sha256 = "fd4e34dd08c5f712c68826710496ac4eab262a4356e06a02718b27dd8c65d35b"; }
-    { locale = "si"; arch = "linux-i686"; sha256 = "6cc4f9828e366d59a86922292ca8878ef4bb6cee9ee5316b8733d0704dc6f390"; }
-    { locale = "si"; arch = "linux-x86_64"; sha256 = "ed3c28af72df9960b08071d181b1d097d0326a0cd6eaae673866083f87db18f5"; }
-    { locale = "sk"; arch = "linux-i686"; sha256 = "cfa4b71bb7acdaa689a28f8aa58f7f9375c7d7e4301cce0aea0eccc60d897d2f"; }
-    { locale = "sk"; arch = "linux-x86_64"; sha256 = "736ff619f9d9848d202fe9eaa56b6a29e37e47589282adf7d97f8d7103edecfe"; }
-    { locale = "sl"; arch = "linux-i686"; sha256 = "c8af219be7f7cc7f878425b446b1c02838f651e64a0fcbfae4ec818326927097"; }
-    { locale = "sl"; arch = "linux-x86_64"; sha256 = "d3309efc0b469e9d24e7e01216b52b31ad854653f3904c76fd136d615d75609b"; }
-    { locale = "son"; arch = "linux-i686"; sha256 = "fdc1e500f8499b648cf0fd3d99601cfcd0f7d89ae09d800520793751a6b32fee"; }
-    { locale = "son"; arch = "linux-x86_64"; sha256 = "e1f7038aa136492e3d296b9ff50a3f815f4b587944783ea0ea607717788cb48b"; }
-    { locale = "sq"; arch = "linux-i686"; sha256 = "c6881862ff53402d427d998c59a741c4abd9b2713c1fbbc5315b140d02445507"; }
-    { locale = "sq"; arch = "linux-x86_64"; sha256 = "2a83117de89e2b9036c0f7fde6617d9f55fef4955432cd566692e7a2829b1128"; }
-    { locale = "sr"; arch = "linux-i686"; sha256 = "f214aa32eef11535a73449d7f2626c90b1ce78e469d96c8cc6cd53979582197b"; }
-    { locale = "sr"; arch = "linux-x86_64"; sha256 = "9931d18c18a785569aade6fd233d3c34910ece758f3355b694b553ce6c5dae7a"; }
-    { locale = "sv-SE"; arch = "linux-i686"; sha256 = "cd5695110c90744a1b750d34c7294f1109b5c7829025eb28101b6ead5bbbcb3d"; }
-    { locale = "sv-SE"; arch = "linux-x86_64"; sha256 = "f52fe8f60420171385638a9de46b2b11c03b13239a17ef9fb4f7305774bab664"; }
-    { locale = "ta"; arch = "linux-i686"; sha256 = "8910a680bc6a6e58433686a020916b072e0d5d95e896cb7fa5a212c00ee20b93"; }
-    { locale = "ta"; arch = "linux-x86_64"; sha256 = "ae727422e4b7cb2de2b098f6b4adedb2dc788b57eda7ec2ee7ac2d60b645ee64"; }
-    { locale = "te"; arch = "linux-i686"; sha256 = "0088dcb813864a4e231afd10d4aefca656131a3589b316721e2d87cb29a78dbf"; }
-    { locale = "te"; arch = "linux-x86_64"; sha256 = "6ef6aa557e691324072d201ad7876dd4d2417dfaaab08d3bfa4620c4626d1380"; }
-    { locale = "th"; arch = "linux-i686"; sha256 = "da72450d756950635c0b2d95285b5d998aeddd60b43d9ca98ac4b1b707289a96"; }
-    { locale = "th"; arch = "linux-x86_64"; sha256 = "89ac8220a7be503ecae8dd5a241df4654b93adfac6f431f08b83bb5f7f63de7f"; }
-    { locale = "tr"; arch = "linux-i686"; sha256 = "64b3e853efe96d75282e0a9ca78db876c3f03b609be0acb551d1d6a7b50e116b"; }
-    { locale = "tr"; arch = "linux-x86_64"; sha256 = "fe01dcbfe855e661c79ec63c80098d18c1a051c85fc3fb27ac3df8b9c6d1df92"; }
-    { locale = "uk"; arch = "linux-i686"; sha256 = "1052bb8de8acd200dfed598f5afc1c87a55772b89b2f2ec59b710af1d1bfea90"; }
-    { locale = "uk"; arch = "linux-x86_64"; sha256 = "986d01b61e36188f1293ee7ab1198f2583605469174e2dd9ead8eec241480cec"; }
-    { locale = "uz"; arch = "linux-i686"; sha256 = "b114d4696cf20320ec71c7ff92ac2d6477784e4f0c9f15a54701473a469e4667"; }
-    { locale = "uz"; arch = "linux-x86_64"; sha256 = "19fdc20d1b6a5b556856ad4d43d05cd7ae4bbd0207d326c9f2b0a4a0e3f9425b"; }
-    { locale = "vi"; arch = "linux-i686"; sha256 = "ec48f6eb7b3fba76d07a4ff4192fe28b4faeaf7dfa2317453f1266dd4cb5e66f"; }
-    { locale = "vi"; arch = "linux-x86_64"; sha256 = "89a9c826522dece360abc207260b6a71955d1c86f8f0b783e3013d4c7d5edfdb"; }
-    { locale = "xh"; arch = "linux-i686"; sha256 = "4671201bd924bfb4e290bdd5247b5d972b2dff986db0dd21b26ee0d30f94566f"; }
-    { locale = "xh"; arch = "linux-x86_64"; sha256 = "f381cc509369405e7a06c78c07de3ee01f8b0cf66d3300cfb10f27cab14d34b0"; }
-    { locale = "zh-CN"; arch = "linux-i686"; sha256 = "abaac014c04bd29dcb5617c489d4b047522f6ede9139781b04c0a73ff20a19a4"; }
-    { locale = "zh-CN"; arch = "linux-x86_64"; sha256 = "5da12cc28e6bad8739a0050410efb1ca22d46a42c33fed312acca29e89de007b"; }
-    { locale = "zh-TW"; arch = "linux-i686"; sha256 = "7279f9ba36dfa988ffade1f54e4f2dcced30be5fab48476d5b6d20d989204274"; }
-    { locale = "zh-TW"; arch = "linux-x86_64"; sha256 = "e943d7736ec12d269512363d20d5b2a2e8c740c81a764f44f308d497fe95f0ea"; }
+    { locale = "ach"; arch = "linux-i686"; sha256 = "6209f90e393bcab9a1a228e21678666e22fc0d0ae6d6d1e46427ca8061395ac8"; }
+    { locale = "ach"; arch = "linux-x86_64"; sha256 = "361107c48b7bab8ef90fe52a70cf83dfb8e34959fc7b134f84f07806090f16ca"; }
+    { locale = "af"; arch = "linux-i686"; sha256 = "d30e713d67fe73e93ee0744eb8fe37c0a6f2bce580d41fd0016dbf7874d532b7"; }
+    { locale = "af"; arch = "linux-x86_64"; sha256 = "baadb9e6fe9f2989b9aa38e48272d6c64ded03e50c305ff75cd96d2aa01b8be7"; }
+    { locale = "an"; arch = "linux-i686"; sha256 = "e037374ef643164b3d155deafc4930e506309fe65e046b979f0a3f010945f386"; }
+    { locale = "an"; arch = "linux-x86_64"; sha256 = "2925fb3b3216efef7f20df4ea949c669864ba70a972652f805db289fa4582c52"; }
+    { locale = "ar"; arch = "linux-i686"; sha256 = "ca264444f656b7c1fff4e5df4ee0843105455acc7923cb644a184e5d54f407d1"; }
+    { locale = "ar"; arch = "linux-x86_64"; sha256 = "a8698544cc0c45796b717d9e8f7710d9d7cfc6e8064bb1f32799f7e453db9c1b"; }
+    { locale = "as"; arch = "linux-i686"; sha256 = "f9c7499816ad535c408ff8df8ffc88eb9bea3c5e04c3a21eea9f7b01f39d713a"; }
+    { locale = "as"; arch = "linux-x86_64"; sha256 = "8956a8388ea5e298c7c3431ae0e4ea660ede4d2a53cc77a44fc5e1708862d7ea"; }
+    { locale = "ast"; arch = "linux-i686"; sha256 = "921bf20a334e5f6086b9028a884783004cc864fb1ecc428e9d6d9275406a71d5"; }
+    { locale = "ast"; arch = "linux-x86_64"; sha256 = "9601db93b85e741d4c795fa38e329a2769badc428438625711c1a9b04b0cf101"; }
+    { locale = "az"; arch = "linux-i686"; sha256 = "e0c267996dcaa772b834108f474060d78ae371800c7e03b4a1176d2a7060f1a0"; }
+    { locale = "az"; arch = "linux-x86_64"; sha256 = "bfe35169efb60deba9ccf68d2be1ae974b9dca5ffb9497057247305386227e17"; }
+    { locale = "be"; arch = "linux-i686"; sha256 = "2665fbe77a98a272c491a1965e7450034dfa5ae3497dd0bf83d2b2464796e0b3"; }
+    { locale = "be"; arch = "linux-x86_64"; sha256 = "a4cb519ee8646edd82b3637f61345b7ab390a19fb8cd8c5006fb2a969b78c226"; }
+    { locale = "bg"; arch = "linux-i686"; sha256 = "82e18e11cdaf80ba0a0ba62fcfa0c9dc99679d16ecf744795e1c0259d20587bf"; }
+    { locale = "bg"; arch = "linux-x86_64"; sha256 = "c7e299cbf53b96a99e41764f2d4caae3176d60b1cdb88de74061b3eaa5761a09"; }
+    { locale = "bn-BD"; arch = "linux-i686"; sha256 = "5c0e584250f802b6c9c4acd5bac5c8cb9b8b0fd6f353f486f8a7deb57ab33a75"; }
+    { locale = "bn-BD"; arch = "linux-x86_64"; sha256 = "3ebdbf1084c78eae134c735c9a33ddc70c6dd36ce13ad46aa3df6a68350a59b8"; }
+    { locale = "bn-IN"; arch = "linux-i686"; sha256 = "b38745650d92b5e7f6deb7e3bbf956673f94b0c95b6aa401d53eaad0427a1894"; }
+    { locale = "bn-IN"; arch = "linux-x86_64"; sha256 = "0af9b53c44b068a983b6c334bb364108bc0caaaadce0824d4337fd92affe1d79"; }
+    { locale = "br"; arch = "linux-i686"; sha256 = "fc88d1c5be76589cf2da0c95e9ccf2b4161b4ffc4ba4254460113f33b4823892"; }
+    { locale = "br"; arch = "linux-x86_64"; sha256 = "f450945308723baca5d7906ceac2ae5ee149f83934f9401ae8a2e0f8fa57e49e"; }
+    { locale = "bs"; arch = "linux-i686"; sha256 = "d82653374d1132c5cd501d4ab16109cabfa2c33f0437ca2541fd99149138c43d"; }
+    { locale = "bs"; arch = "linux-x86_64"; sha256 = "05bc5002cd1a2e009170d89bac4585bbcc3b90d47229595f0e340821fa057c5e"; }
+    { locale = "ca"; arch = "linux-i686"; sha256 = "da39d63ba9db00f00aab468e7ac023d8f1670c173b20a7f7b3fbb765cf231566"; }
+    { locale = "ca"; arch = "linux-x86_64"; sha256 = "03895ba51afce4b3f09e9f65ab8e8dd158fc4b3c0c871ff6c754415d2514423d"; }
+    { locale = "cs"; arch = "linux-i686"; sha256 = "e29d237a8e8bdfacadf98f6aef749d6ce50be188f0c88a61876d82510b8ee3ec"; }
+    { locale = "cs"; arch = "linux-x86_64"; sha256 = "76fa1076a4993bfc0062e1a9d96fe9f8c7e8a9ecfc12eca05ce6f5d91ff9c172"; }
+    { locale = "cy"; arch = "linux-i686"; sha256 = "40181a48f78d760b22e549077dbf5dc9ecfa28691d4887cc6bb6284e6df7f530"; }
+    { locale = "cy"; arch = "linux-x86_64"; sha256 = "cae1a0a579a827202ca1fda5597510901c5d14b56666f9ff80695b2b2fea7b0c"; }
+    { locale = "da"; arch = "linux-i686"; sha256 = "7c61f5fa1183b69680f5b8887736b04d096f4373618669ff36dbccec8919a0b6"; }
+    { locale = "da"; arch = "linux-x86_64"; sha256 = "5a5088811da3b6bd29577becb9ca3ecc947b5ff2c9b60e21bb879ad6daba2990"; }
+    { locale = "de"; arch = "linux-i686"; sha256 = "cee0064752f8cfa8094dd49423b58f9fc0179b3efe47984ac104c51f1658ecc2"; }
+    { locale = "de"; arch = "linux-x86_64"; sha256 = "f451e91b55dd986cc720fb20f10fafd03e4ff1ea6a1e53e107d59663cc2da148"; }
+    { locale = "dsb"; arch = "linux-i686"; sha256 = "edae234cf7b282f66b07bb5d0e918344e335e0fe29607ac0f78d7f7f9421beef"; }
+    { locale = "dsb"; arch = "linux-x86_64"; sha256 = "4d479af598a67b99639546f13f3126f622776bdeb52119e11ca7d583180a11a1"; }
+    { locale = "el"; arch = "linux-i686"; sha256 = "518d9669062d96f957f64ca75498ca0d822a1806f31cab55c3b3d9d094b1f450"; }
+    { locale = "el"; arch = "linux-x86_64"; sha256 = "b63a45d2326b7cfca8f1459c1476545b17a2ec85e784cc7a9062f27263f27ba1"; }
+    { locale = "en-GB"; arch = "linux-i686"; sha256 = "5ba62d7224a1711826f8a80037a5f5909899655abd56b8f1af433e8a42848e13"; }
+    { locale = "en-GB"; arch = "linux-x86_64"; sha256 = "e0c37de19ed7471062b4f2cdda3bff19c44e6cc2f4cba86b172224e15070950b"; }
+    { locale = "en-US"; arch = "linux-i686"; sha256 = "43ff37fc9138b185a052966b69901c461b7fed6d642bf483be27e0ccd8e6c5dc"; }
+    { locale = "en-US"; arch = "linux-x86_64"; sha256 = "7fb7b550752dfbaeb285149d178bdee5c690c17842b5b98573f137cc5fce9198"; }
+    { locale = "en-ZA"; arch = "linux-i686"; sha256 = "829fa39c79ded92171a015c923056f219f75ff23fa6f7e164b75350e91cf5618"; }
+    { locale = "en-ZA"; arch = "linux-x86_64"; sha256 = "7dc320d37643badc4b408b61f83364ca91f6c0d62d3976ee06abe82e1f43b6e1"; }
+    { locale = "eo"; arch = "linux-i686"; sha256 = "b1141f4b90fdc889ba08ccbebe2df9f0c1c99116fe2648f6ae0282ec2635c499"; }
+    { locale = "eo"; arch = "linux-x86_64"; sha256 = "ae078daa20df9c4dc58c4cb280db920b1aac1b5ef8bb505ee46dfb3a5c41886c"; }
+    { locale = "es-AR"; arch = "linux-i686"; sha256 = "081a57abc67cc7cecc25fd5620bccfc1da4f1d77566252f77df171e9c5ec68be"; }
+    { locale = "es-AR"; arch = "linux-x86_64"; sha256 = "d0776e74d9afb967f6d23576d07767c66a222fbe32a87eceba8dce615df91e07"; }
+    { locale = "es-CL"; arch = "linux-i686"; sha256 = "d0e2c3a94b51bb088c1ce095219122a2728d8d70e77597ce8819343ef1f7709c"; }
+    { locale = "es-CL"; arch = "linux-x86_64"; sha256 = "30fa12adfcdb88f737b5887710008a1b8463d559ba49cc99d0de5872ccf0dc57"; }
+    { locale = "es-ES"; arch = "linux-i686"; sha256 = "27a5ca0fd64505acc3e6fb3eccd87a370d5e229685bbd87bd34797bb79ac8ed3"; }
+    { locale = "es-ES"; arch = "linux-x86_64"; sha256 = "b8936446056cd6afc111bf3602bbb08c0a7a6f1bfa7b017f8e314e2023f8ba1a"; }
+    { locale = "es-MX"; arch = "linux-i686"; sha256 = "41cb09ea7fe4fef392ed588b6181105e8c660c1ff5f867ed8fdbcd007d6f1537"; }
+    { locale = "es-MX"; arch = "linux-x86_64"; sha256 = "3e9923b253c61cee4776768a97fa6ff222cfa486f8ffe553aa094584ec179c24"; }
+    { locale = "et"; arch = "linux-i686"; sha256 = "b323df7bdee2d53aae5610af12f1b5792a374ecac15e1599511d169b55a6fc60"; }
+    { locale = "et"; arch = "linux-x86_64"; sha256 = "c20ccb0494874d44b8529bd69e93aa51005f795aa67c754247f14208ca561d93"; }
+    { locale = "eu"; arch = "linux-i686"; sha256 = "dd9b91f72e5f788349090e166537a26b6e0c8ff55464404c743e70be9a8dca85"; }
+    { locale = "eu"; arch = "linux-x86_64"; sha256 = "3790f4800773fda38bc90b01e97480e3a77e0ed9f7c72f0350acd8c1ed110f30"; }
+    { locale = "fa"; arch = "linux-i686"; sha256 = "bd80b5c570436c867f4ea2c75429876316d0612080fa518c2304f3fe2a41d4c1"; }
+    { locale = "fa"; arch = "linux-x86_64"; sha256 = "6b8a533ea4de786a7cfb3ee0ee14eb13b8766c0d737bd8706d8e271808e46b5f"; }
+    { locale = "ff"; arch = "linux-i686"; sha256 = "076527e686a15699d03e12288c17777ea817184edc210b91ca3454a75dc9c636"; }
+    { locale = "ff"; arch = "linux-x86_64"; sha256 = "6b5be72e24e7018954022f293c4408213ebd897467d3decde8e0ad1f553f721a"; }
+    { locale = "fi"; arch = "linux-i686"; sha256 = "13c04b2f79683e090773c81997bd31c5761ae8af8f701ea6493dea5a91c14d68"; }
+    { locale = "fi"; arch = "linux-x86_64"; sha256 = "50acccc46d45729cad24b140b281a838f8962976122ac847bb7d442485f28eed"; }
+    { locale = "fr"; arch = "linux-i686"; sha256 = "41b1ebada817fabe780de2acb84815a13df83523e5c5c59e0df7865afc744ea6"; }
+    { locale = "fr"; arch = "linux-x86_64"; sha256 = "019f77e22bd4e22f0afb576415f165ca5deda49cb4a2980349a37b15edfeb9d1"; }
+    { locale = "fy-NL"; arch = "linux-i686"; sha256 = "1df3c73168d24a04bd38c0d9159e9c73440123755fab86c11147c66c8af5fb64"; }
+    { locale = "fy-NL"; arch = "linux-x86_64"; sha256 = "0bb03c51945c55bf3f4049c1830fa5f1e41e58dae1a3c4dbde0d3fe8d7c0f786"; }
+    { locale = "ga-IE"; arch = "linux-i686"; sha256 = "4915e3e3b41ce9c8b5975eab5af24867da00ab0266fc129de9cab1b4930d5308"; }
+    { locale = "ga-IE"; arch = "linux-x86_64"; sha256 = "e6141ccad73235cc530aba1a80fb6bf3023d5b56f085c8f2abd83403d61e97d4"; }
+    { locale = "gd"; arch = "linux-i686"; sha256 = "ce00379b65558d4b93e603ecdcc3b315142a5c475ddd99a19669828e3a0c986a"; }
+    { locale = "gd"; arch = "linux-x86_64"; sha256 = "d91598c5f7d57cc8be7ab49c7490ce4eb1c67d1fd8e3bc8d51fc023e27e1c01a"; }
+    { locale = "gl"; arch = "linux-i686"; sha256 = "8876fdd3ee925d75d1ae0149eefb8a08aa87f050edb3a923a7b320321fc8d9b0"; }
+    { locale = "gl"; arch = "linux-x86_64"; sha256 = "74c411234d306df04a89b75b3aeb676dda6df36c1e14d3418e6e40a7a85ef80c"; }
+    { locale = "gn"; arch = "linux-i686"; sha256 = "93d693ead3fffc979dd8048c120b427c51b0d0daaffffcf5d9786563520ebcd8"; }
+    { locale = "gn"; arch = "linux-x86_64"; sha256 = "5938d2d67c4a98d91a8f94c5ce80290e203b5adfa5f01269fdfc2dcdb67897f6"; }
+    { locale = "gu-IN"; arch = "linux-i686"; sha256 = "febe2bfa7bf139fd59de505d2b362d41538b15b6959f63e61f1476a7059745ac"; }
+    { locale = "gu-IN"; arch = "linux-x86_64"; sha256 = "2fafe055179a19607ac18aee49923be6a1c5b1e94a5c51ab64ae4b986f5e1755"; }
+    { locale = "he"; arch = "linux-i686"; sha256 = "6044a75ed354c2a9b379eaed000a715774feba5737432c3523d1dc98b1c5e50a"; }
+    { locale = "he"; arch = "linux-x86_64"; sha256 = "1a4f92690fba4b1badcac502983890808757f2f955fd4666bf404e8bf0d5ccc4"; }
+    { locale = "hi-IN"; arch = "linux-i686"; sha256 = "e3ba599cbbd9501d0851569eb60bd3487054755248b4a7b18825bc0030fc27d7"; }
+    { locale = "hi-IN"; arch = "linux-x86_64"; sha256 = "f105acdd5def23d594ae812919fe6f40e1286c8765af15eaeaacf38cb07187bc"; }
+    { locale = "hr"; arch = "linux-i686"; sha256 = "28186f11aff9925b4354ea3b72091cef92827f6d50eb18ac56b30ed8c4740577"; }
+    { locale = "hr"; arch = "linux-x86_64"; sha256 = "1ddd51def618a9a11e6fdd660644d07b0128ea83e3da83d7d09b4b233655627a"; }
+    { locale = "hsb"; arch = "linux-i686"; sha256 = "dfa29e33bca7ba8c202ff3e9d930b9df563fc740b072daad125c23341b91d08b"; }
+    { locale = "hsb"; arch = "linux-x86_64"; sha256 = "0d0ce201a293d3e1bdc3233b3628997361c297367b9d626ff0c8cffe57c16070"; }
+    { locale = "hu"; arch = "linux-i686"; sha256 = "8b7486ea1a0f6207352bb9ed676605025ba2fef96cf0d907a0cd438fe960f9ad"; }
+    { locale = "hu"; arch = "linux-x86_64"; sha256 = "80ecbb4d0912005192811e477c72f894526ddf007251f8d4fb28c9aa99774519"; }
+    { locale = "hy-AM"; arch = "linux-i686"; sha256 = "4c512c42764a6c1ba138ccef2cc04a8d8b17eed7ac91075ff024ace1131660cc"; }
+    { locale = "hy-AM"; arch = "linux-x86_64"; sha256 = "771245efc9aae4cc3fbd31a0157e0fa08b39105d15ae89a3864ab4e252bb83fb"; }
+    { locale = "id"; arch = "linux-i686"; sha256 = "eda77a15502d944cc52654e8bc57412de4adf317c80306047acc90248924f88c"; }
+    { locale = "id"; arch = "linux-x86_64"; sha256 = "1ce1edc43c7cb38704d8553de32dbadc28c6047ffcdacc8539f8ec84d2699d45"; }
+    { locale = "is"; arch = "linux-i686"; sha256 = "1f1070df9e929923aa0a104b4a0d6ccd90b4914563cddad90af45074fb78bdd7"; }
+    { locale = "is"; arch = "linux-x86_64"; sha256 = "619c662cc30929401dbfdd258241d9cabd8d2ca0558ee542baa2c549b0a58dc8"; }
+    { locale = "it"; arch = "linux-i686"; sha256 = "a9af20b9599fcdff7bcc0fd67a1d7da569ddba14b2ddf2b5d4c987e26d1b65bb"; }
+    { locale = "it"; arch = "linux-x86_64"; sha256 = "4c93496ce519c7511415dc58f34aa60f22f538169eaf1b1a1392804a76113c42"; }
+    { locale = "ja"; arch = "linux-i686"; sha256 = "dcff2f2e517f70f36e895d290deaee643ee2766432e0969a73ef11e6f0b19ea2"; }
+    { locale = "ja"; arch = "linux-x86_64"; sha256 = "62a092847f4a2e617017305e672ba83905e89e109672b9276a3725f4db2791a2"; }
+    { locale = "kk"; arch = "linux-i686"; sha256 = "f848fd4fbd00f0d9975636b414e46cf561f232b6f865920c384a5edc500d8a3f"; }
+    { locale = "kk"; arch = "linux-x86_64"; sha256 = "bd69897b9127bbdb8d4a3804370ad40a5a9e5d9e251d4dcba3d0d00dd93cdfcf"; }
+    { locale = "km"; arch = "linux-i686"; sha256 = "5185ee2d5cc96393524a98d6f9338a3493a07ee766bdd531ee25cb21227a7ddb"; }
+    { locale = "km"; arch = "linux-x86_64"; sha256 = "2f2a48a727ab1ce0421feed6f33f2e7759eb659b963af30b3e12fd4dc4aed0a4"; }
+    { locale = "kn"; arch = "linux-i686"; sha256 = "c1f2cc55a0987fe78689133a4c0e98de2581a924aef986d859288d8161e5dd93"; }
+    { locale = "kn"; arch = "linux-x86_64"; sha256 = "9b0f02c738473897e9bb0cd9fad96b31acab8c4b0a6a5e7d463f2a28a9f63ade"; }
+    { locale = "ko"; arch = "linux-i686"; sha256 = "9e633e6808b824a1af8cd2c383996680723ec26a9cd097054fb4f09609ac8eee"; }
+    { locale = "ko"; arch = "linux-x86_64"; sha256 = "6fb1b7c31fef13dffefbe9e9f9dd3dbe1e7148bf155fb4270cd212f0c91b8ad4"; }
+    { locale = "lij"; arch = "linux-i686"; sha256 = "74264726a86988ba5fd4c676b6048e49213c0cd3aceace7037aac40654a04570"; }
+    { locale = "lij"; arch = "linux-x86_64"; sha256 = "540557ef228bc25fe0a855a214adae73f7d4ab59730988109730914dcfa65d38"; }
+    { locale = "lt"; arch = "linux-i686"; sha256 = "6bc3dc38d381cc8798e587915cafd445f563a75b4e345229fc430266e96672b3"; }
+    { locale = "lt"; arch = "linux-x86_64"; sha256 = "77609ac4fd7031087dd8f09e92bddd628df2bc4f140843f805f2f35b096d2bf6"; }
+    { locale = "lv"; arch = "linux-i686"; sha256 = "79430668dc8116bf0c01b6eb948c77e739be038d6a906c3d6ba6faaaa925c168"; }
+    { locale = "lv"; arch = "linux-x86_64"; sha256 = "8796e3ba9e83c117984afca70f309c570f4c07a06225351466b27bf1686a84de"; }
+    { locale = "mai"; arch = "linux-i686"; sha256 = "2fd3d3d5de47aa7d0bc76ae76f752a3e21e1b66743ff8cc7d64f5cc4c3c60901"; }
+    { locale = "mai"; arch = "linux-x86_64"; sha256 = "fbcb4940ef134be2ccea8482fda9d9d5f9584a7190712ba363d729f02977d9c9"; }
+    { locale = "mk"; arch = "linux-i686"; sha256 = "57a339aab9fa944efe8bea64646b64226c1c3343be7c1907365b474ced75c9da"; }
+    { locale = "mk"; arch = "linux-x86_64"; sha256 = "ef1fee644d736baaf2fc558f786f6f5d47a22d033b540d2f6fca07e3f9a23262"; }
+    { locale = "ml"; arch = "linux-i686"; sha256 = "a407162fbb3d3403151a26cec10a2d3fda442a3ca195b29a3ca52cffda911430"; }
+    { locale = "ml"; arch = "linux-x86_64"; sha256 = "72fea4e4ff64610c0fd8941846d2ca3b497f4b26325dbce5e13e26fb900a1e6a"; }
+    { locale = "mr"; arch = "linux-i686"; sha256 = "f24a9183dbef7a92cf566e941ca583d8f0983a5054598bf95cd88a6d1791c84c"; }
+    { locale = "mr"; arch = "linux-x86_64"; sha256 = "1d2928c82a41497063ca77eacffc90bf9f045c426b6b91e1c67b66726915f0b4"; }
+    { locale = "ms"; arch = "linux-i686"; sha256 = "49d34668596714108f06aad7fdd4fff0636a712024b96ad1c2cd13cdb379286f"; }
+    { locale = "ms"; arch = "linux-x86_64"; sha256 = "6b83ba0005adc53f142a37d03c94663421d4738910e2519733f9b426231a1c15"; }
+    { locale = "nb-NO"; arch = "linux-i686"; sha256 = "0803be8e1b78b06d64d9035897be4d87052ed9f81420e363cfce22cd5c20d158"; }
+    { locale = "nb-NO"; arch = "linux-x86_64"; sha256 = "a8c7f184c991cdb75652aaf9fccc4a3cd527bf272053e48af1f677730ee806d9"; }
+    { locale = "nl"; arch = "linux-i686"; sha256 = "687409c6ab249d273e662b4b2dae3a3f7b1ca850a0fa169567597c8532706e1a"; }
+    { locale = "nl"; arch = "linux-x86_64"; sha256 = "a4d691eb171d50dd92c25bab6fb42b9a08e15a6f2af86f26dce82b46ecf95b5a"; }
+    { locale = "nn-NO"; arch = "linux-i686"; sha256 = "3a07935508d223b43ca964d9029452b6608b95bb005537225903b0946ef877fd"; }
+    { locale = "nn-NO"; arch = "linux-x86_64"; sha256 = "b84d35093d340268e3155d05cd36b3c36509477650b50dbf4f001dbcedc887d6"; }
+    { locale = "or"; arch = "linux-i686"; sha256 = "489337af6c8dddd149fb58b212cfff589fd6f6739013dcd3a6c3a14822d9c874"; }
+    { locale = "or"; arch = "linux-x86_64"; sha256 = "cf94fc2a9b9ea859267a8aa153152dd9389b603014bfa78781114445ddba0fda"; }
+    { locale = "pa-IN"; arch = "linux-i686"; sha256 = "5b2e4dfa4487fbd22744e373655e375aa382057d43845378fd888726691caa24"; }
+    { locale = "pa-IN"; arch = "linux-x86_64"; sha256 = "f5c76ffbad2845632fc5837a9f6651f7afb765e47784bd172db8e850b9b39858"; }
+    { locale = "pl"; arch = "linux-i686"; sha256 = "3b08dac02114f0e24e68b2ff64c66e51334a9347f6f42a3014124ab3a1c62ab3"; }
+    { locale = "pl"; arch = "linux-x86_64"; sha256 = "1e8b2a42472cde3272ad481312aaa1868ab73d84b107d7d30f6d8ae2fededa75"; }
+    { locale = "pt-BR"; arch = "linux-i686"; sha256 = "4fcde36825f63af9684dfe33feae825cd8edcd513c7ad6f6d4792591d3fb92ab"; }
+    { locale = "pt-BR"; arch = "linux-x86_64"; sha256 = "c54f06e4ef9efa6eb74c1196c61b15586fc6667a8a90013941b09e6d2874fbf7"; }
+    { locale = "pt-PT"; arch = "linux-i686"; sha256 = "ee9a377c8f2d8b2df1af8a622f3c95b037a28eee3198d582eda2b6a9bc7cde24"; }
+    { locale = "pt-PT"; arch = "linux-x86_64"; sha256 = "eb556b7f61651dcd12e1c354b22330037b303e68a4d8d0900dfb9be99e94d905"; }
+    { locale = "rm"; arch = "linux-i686"; sha256 = "c57893bab3a4c65b8e525a5c116bccf7e9fed1b9e64c2684500da35c89df39bc"; }
+    { locale = "rm"; arch = "linux-x86_64"; sha256 = "47965737a1ea3a01a80cda0ede2a7c0c46b5fcd5aac5dc2a6daad8a0e2a5e4c9"; }
+    { locale = "ro"; arch = "linux-i686"; sha256 = "c33990dcc849687f6dc97f7d6f46e52038acf0d9e1320204936fb7dc6c72346e"; }
+    { locale = "ro"; arch = "linux-x86_64"; sha256 = "71deb898c7e04f9b108b5196b38d9ec087100eb88c2f89059e8341511901fc9a"; }
+    { locale = "ru"; arch = "linux-i686"; sha256 = "bd34597504b470e39277ad313a53f64fb675e5f661dd10859a6296833138ad9e"; }
+    { locale = "ru"; arch = "linux-x86_64"; sha256 = "145c7a86a462067dc036d59af5fec0ed2ca001bd51dd3fc5aecfaaafdaf7e5da"; }
+    { locale = "si"; arch = "linux-i686"; sha256 = "be72f4604ea8b645c78a320834416d8b9e1d1a83ff1504c480c54b9cdce0dff0"; }
+    { locale = "si"; arch = "linux-x86_64"; sha256 = "d3289fd2cca1d0e7fbf4999dc8aafce3b8885f28bb0f8bebdb7661564e7728da"; }
+    { locale = "sk"; arch = "linux-i686"; sha256 = "484100108d14988f9c1ea2cc1cd18d5a678ae7b41d081e4b50b4fecc1677cb1e"; }
+    { locale = "sk"; arch = "linux-x86_64"; sha256 = "e9148520283059b28f2ae304ed69033bdab2c4b86b40b3e0e0dafd1eaf6d0548"; }
+    { locale = "sl"; arch = "linux-i686"; sha256 = "5baa8aa1ada3cdde40f5d23d1a7c412534a2195eaf6ef60de36a46e5500899cf"; }
+    { locale = "sl"; arch = "linux-x86_64"; sha256 = "05a8cc6b4130979ca089bbc13d3e05ff6ee5f0deb734d21e07ecbdf63c65a433"; }
+    { locale = "son"; arch = "linux-i686"; sha256 = "23919aa66b9e4f8f64855eba111d5f0c4aae115b018d4f4c0957088ad5ac1416"; }
+    { locale = "son"; arch = "linux-x86_64"; sha256 = "26564f805175f2eed0aae9c7716956bbade4f854487b5f61d5a34f246331fbfa"; }
+    { locale = "sq"; arch = "linux-i686"; sha256 = "63f29e7099f8dd1b3428880afc442ce326ea6629044126eedea03a48da335d6c"; }
+    { locale = "sq"; arch = "linux-x86_64"; sha256 = "dd940193762147d7d919b1ebba7ad6c1b24533022736928977f3b277ea4775fa"; }
+    { locale = "sr"; arch = "linux-i686"; sha256 = "38d5f6509db3b76744652ff0940b568eba4ec796da3412ef91bc0d0a3ed777a4"; }
+    { locale = "sr"; arch = "linux-x86_64"; sha256 = "778a68324df22e1425031489d147a29eedacadaf5edabffa0c1e1244c6a3a444"; }
+    { locale = "sv-SE"; arch = "linux-i686"; sha256 = "0100858151314928a3912540bb54e4751da431faeaf92ebe1cbb972ec02f753c"; }
+    { locale = "sv-SE"; arch = "linux-x86_64"; sha256 = "5fc125fa21e1e1ae13beb71c912d5017f9645543185d85534770dcc36e7739a1"; }
+    { locale = "ta"; arch = "linux-i686"; sha256 = "e0a3f7728d156f8221f66dc0d2a7c8f88c8d5c7e8150628ed31f2ffaf997bcad"; }
+    { locale = "ta"; arch = "linux-x86_64"; sha256 = "6027624f7af452eae92a24bdffe7b48900a74192458387185a36233c7a804af3"; }
+    { locale = "te"; arch = "linux-i686"; sha256 = "63655730c9614bc03b6b5ffcecbc054a11ea22ca29ad8cea52fb4556705ca1f2"; }
+    { locale = "te"; arch = "linux-x86_64"; sha256 = "74105a184ea4d4df4639c5c7e113a1064081d46b467f74c7de447c499d7eb432"; }
+    { locale = "th"; arch = "linux-i686"; sha256 = "98e1df8dd2d2e01055fd63aea1f4369eebf59c32e8ae3192e97f43c8110761bf"; }
+    { locale = "th"; arch = "linux-x86_64"; sha256 = "af850555ff8c50af5d017a257ff252df17efe97593ae00436648e66e7b24b5eb"; }
+    { locale = "tr"; arch = "linux-i686"; sha256 = "be457fde754b8bc654a36e4a4ad63fdd2cb091e32ff3bda131f3d469b04fe843"; }
+    { locale = "tr"; arch = "linux-x86_64"; sha256 = "089dd35099a571b449c19035d289f95837b6adcdaea88078d45f47bffe76c2c1"; }
+    { locale = "uk"; arch = "linux-i686"; sha256 = "b75441c6f18d20518caecf3370cfc4cbccfae6a88f7f58b9fc850896604b035f"; }
+    { locale = "uk"; arch = "linux-x86_64"; sha256 = "570368514a1717e7118bc7e5f440ccf4be6f66fc6f3eb606b463be9d23927f97"; }
+    { locale = "uz"; arch = "linux-i686"; sha256 = "4ad527c925d5f3e4097599c42635ee334a1652a2eaa28d8dd9ea8351ece8989d"; }
+    { locale = "uz"; arch = "linux-x86_64"; sha256 = "de684dc428e37db12dba34a56edfb2eec93ef8ac1193143f552cc0c91051a377"; }
+    { locale = "vi"; arch = "linux-i686"; sha256 = "ad32e12c6a25f8a9720f1d0b81695d882f768d54c9c0c7820cf1cc4ddffc0138"; }
+    { locale = "vi"; arch = "linux-x86_64"; sha256 = "8cbc3aac606c264e0c0604696440fb027fc27f44665f50ef2f4c1d8f225d2965"; }
+    { locale = "xh"; arch = "linux-i686"; sha256 = "bb16ffd46c80b1527ee0cc4a5f723d471d212fcbc959bd9c1ae4fce053524a45"; }
+    { locale = "xh"; arch = "linux-x86_64"; sha256 = "159b04ae14a4b8d605cf2bb78643fde57a159398db9b9cf38ef62affec50a303"; }
+    { locale = "zh-CN"; arch = "linux-i686"; sha256 = "48b1555c9a81f6fa08a5258e2dae9c18cfffa0f75e09a9b8970738c367939c28"; }
+    { locale = "zh-CN"; arch = "linux-x86_64"; sha256 = "e6b99f2951212e2edf66cc00d4a50b788f811852b643ebd59deafad882eaed14"; }
+    { locale = "zh-TW"; arch = "linux-i686"; sha256 = "c76ff3c6a8482cfb06609cc3fd36cbfe62e33eea11df50501b741058e080c672"; }
+    { locale = "zh-TW"; arch = "linux-x86_64"; sha256 = "b7ea39c4791a8201c1fdabf7399bca5660745d60e78e7c22f5b0d63cf6b59093"; }
   ];
 }
