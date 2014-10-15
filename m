From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] firefox-bin: uses sha1 provided by Mozilla
Date: Wed, 15 Oct 2014 10:12:07 +0000
Message-ID: <4540.patch.4d895918037f@nixpkgs.nixlore.dev>
In-Reply-To: <4540@nixpkgs.nixlore.dev>
References: <4540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4540/commits/4d895918037f7da4f31526df363d3ebf2c7d5d31
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/default.nix          |   2 +-
 .../browsers/firefox-bin/generate_sources.rb  |  58 +--
 .../browsers/firefox-bin/sources.nix          | 368 +++++++++---------
 3 files changed, 205 insertions(+), 223 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index f05f101ab23f..7e48eb83653d 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://download-installer.cdn.mozilla.net/pub/firefox/releases/${version}/${source.arch}/${source.locale}/firefox-${version}.tar.bz2";
-    inherit (source) sha256;
+    inherit (source) sha1;
   };
 
   phases = "unpackPhase installPhase";
diff --git a/pkgs/applications/networking/browsers/firefox-bin/generate_sources.rb b/pkgs/applications/networking/browsers/firefox-bin/generate_sources.rb
index d0ae25329493..eabff067f750 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/generate_sources.rb
+++ b/pkgs/applications/networking/browsers/firefox-bin/generate_sources.rb
@@ -1,4 +1,6 @@
-# TODO share code with thunderbird-bin/generate_nix.rb
+# TODO share code with thunderbird-bin/generate_sources.rb
+
+require "open-uri"
 
 version = if ARGV.empty?
             "latest"
@@ -6,58 +8,38 @@ version = if ARGV.empty?
             ARGV[0]
           end
 
-base_path = "download-installer.cdn.mozilla.net/pub/firefox/releases"
+base_path = "http://download-installer.cdn.mozilla.net/pub/firefox/releases"
 
-arches = ["linux-i686", "linux-x86_64"]
+Source = Struct.new(:hash, :arch, :locale, :filename)
 
-arches.each do |arch|
-  system("wget", "--recursive", "--continue", "--no-parent", "--reject-regex", ".*\\?.*", "--reject", "xpi", "http://#{base_path}/#{version}/#{arch}/")
+sources = open("#{base_path}/#{version}/SHA1SUMS") do |input|
+  input.readlines
+end.select do |line|
+  /\/firefox-.*\.tar\.bz2$/ === line && !(/source/ === line)
+end.map do |line|
+  hash, name = line.chomp.split(/ +/)
+  Source.new(hash, *(name.split("/")))
+end.sort_by do |source|
+  [source.locale, source.arch]
 end
 
-locales = Dir.glob("#{base_path}/#{version}/#{arches[0]}/*").map do |path|
-  File.basename(path)
-end.sort
-
-locales.delete("index.html")
-locales.delete("xpi")
-
-# real version number, e.g. "30.0" instead of "latest".
-real_version = Dir.glob("#{base_path}/#{version}/#{arches[0]}/#{locales[0]}/firefox-*")[0].match(/firefox-([0-9.]*)/)[1][0..-2]
-
-locale_arch_path_tuples = locales.flat_map do |locale|
-  arches.map do |arch|
-    path = Dir.glob("#{base_path}/#{version}/#{arch}/#{locale}/firefox-*")[0]
-
-    [locale, arch, path]
-  end
-end
-
-paths = locale_arch_path_tuples.map do |tuple| tuple[2] end
-
-hashes = IO.popen(["sha256sum", "--binary", *paths]) do |input|
-  input.each_line.map do |line|
-    $stderr.puts(line)
-
-    line.match(/^[0-9a-f]*/)[0]
-  end
-end
+real_version = sources[0].filename.match(/firefox-([0-9.]*)\.tar\.bz2/)[1]
 
+arches = ["linux-i686", "linux-x86_64"]
 
 puts(<<"EOH")
-# This file is generated from generate_sources.rb. DO NOT EDIT.
+# This file is generated from generate_nix.rb. DO NOT EDIT.
 # Execute the following command in a temporary directory to update the file.
 #
-# ruby generate_sources.rb > sources.nix
+# ruby generate_source.rb > source.nix
 
 {
   version = "#{real_version}";
   sources = [
 EOH
 
-locale_arch_path_tuples.zip(hashes) do |tuple, hash|
-  locale, arch, path = tuple
-
-  puts(%Q|    { locale = "#{locale}"; arch = "#{arch}"; sha256 = "#{hash}"; }|)
+sources.each do |source|
+  puts(%Q|    { locale = "#{source.locale}"; arch = "#{source.arch}"; sha1 = "#{source.hash}"; }|)
 end
 
 puts(<<'EOF')
diff --git a/pkgs/applications/networking/browsers/firefox-bin/sources.nix b/pkgs/applications/networking/browsers/firefox-bin/sources.nix
index ac81ceaa2cc6..2445221cf46d 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/sources.nix
@@ -1,192 +1,192 @@
-# This file is generated from generate_sources.rb. DO NOT EDIT.
+# This file is generated from generate_nix.rb. DO NOT EDIT.
 # Execute the following command in a temporary directory to update the file.
 #
-# ruby generate_sources.rb > sources.nix
+# ruby generate_source.rb > source.nix
 
 {
   version = "33.0";
   sources = [
-    { locale = "ach"; arch = "linux-i686"; sha256 = "044a4436ad91bfc794611e2cb33a803308d3b0c0ffcc0d911330734bc829340b"; }
-    { locale = "ach"; arch = "linux-x86_64"; sha256 = "c547ef5804efc2ebad7ff5537525fba9e144306cf711ecf47e68699851adb124"; }
-    { locale = "af"; arch = "linux-i686"; sha256 = "a4842ec12976d0f21b3ff90eec571d8b171edf8c07f43a29f33b56b052901254"; }
-    { locale = "af"; arch = "linux-x86_64"; sha256 = "b7f798d886e2c55d17c7cc9fb70b36b9ce5f1cc13132664e73722687ff926f07"; }
-    { locale = "an"; arch = "linux-i686"; sha256 = "e5dc1ddf758de95dd07c75553589e475be2719e75fcb66647b4c0a5a2b8d1874"; }
-    { locale = "an"; arch = "linux-x86_64"; sha256 = "571b8fc01d3bc24981c1b4033f5a1a17a8810f227537df7ada12cd2e95e6d3db"; }
-    { locale = "ar"; arch = "linux-i686"; sha256 = "888a99e34d0a138d1ff8f5122e3edaa72a2e0e6637bed4bf7a60d71831fc6f31"; }
-    { locale = "ar"; arch = "linux-x86_64"; sha256 = "a5c520e54970028c0d9d0e6363f0c641089fcb0249c55888cac97b1b71c69a33"; }
-    { locale = "as"; arch = "linux-i686"; sha256 = "012f46ecf6dc0a77da06d289eea7ecaa17c74f2654e9604cc22436a28cc58ac9"; }
-    { locale = "as"; arch = "linux-x86_64"; sha256 = "f004bba04c3361252853f4fa7006ba1edd0bae281e152d01957bf809db2572d6"; }
-    { locale = "ast"; arch = "linux-i686"; sha256 = "4113bfd066c9df0d28b417a2f1f485e2e0034499bd64d63100d91f1d92a9cf50"; }
-    { locale = "ast"; arch = "linux-x86_64"; sha256 = "eea05cd8334bc8f381c32f2eb3499679291faa3ba8decf3669263173ad201f57"; }
-    { locale = "az"; arch = "linux-i686"; sha256 = "9db15db030507afb4ff2d249e968c6f99fd874e631efe7177e282ea4d160dc5a"; }
-    { locale = "az"; arch = "linux-x86_64"; sha256 = "e054c46ef7ef0d91f7f36d276e076492a8d1a88a4aaae5a42a409d19f3f2bff7"; }
-    { locale = "be"; arch = "linux-i686"; sha256 = "a5354bd3219be4d3448c7b8129c8147c10269308d46b60cc18c7367b45599518"; }
-    { locale = "be"; arch = "linux-x86_64"; sha256 = "5458d25c30a9f69f7080f18981d12489d28e7df3d2fef6cdf54ac2ddbcbb0dfe"; }
-    { locale = "bg"; arch = "linux-i686"; sha256 = "d3c08dd2b123de56d8250c9e4387bd336d5743c5191ac30cf75c2ed33eb5211d"; }
-    { locale = "bg"; arch = "linux-x86_64"; sha256 = "e0805c07698076a233459014167db7828ef6e9b82d97558b21a7a72dd12fba81"; }
-    { locale = "bn-BD"; arch = "linux-i686"; sha256 = "249a9243556b37cf730440793bf8fb5a688237cd2f1f5695c1abf22b2d52d1cb"; }
-    { locale = "bn-BD"; arch = "linux-x86_64"; sha256 = "096f3574766ceccd33a5e099dec7ffd7d7fbd2ad88003be2eb4003eb81bfba51"; }
-    { locale = "bn-IN"; arch = "linux-i686"; sha256 = "9031e9967f4f8ec674006834500b1b78dd672dba80f4ca165a91dcdb9f615ac7"; }
-    { locale = "bn-IN"; arch = "linux-x86_64"; sha256 = "a98e9295b672ea212bc0f5f516394d0e95c2b78c52d3d581ed462e23c19e10d0"; }
-    { locale = "br"; arch = "linux-i686"; sha256 = "40f74ca67dca878d51906c612d44c59d49e0087876c3f1af571bac46221f746d"; }
-    { locale = "br"; arch = "linux-x86_64"; sha256 = "ca85ab1a9bcd142da3fc08d3a08eb21375eacd7cb049afb644bcfc5928f3caaf"; }
-    { locale = "bs"; arch = "linux-i686"; sha256 = "7c10d93acee246464815a477676132518fd87233dac10d258a8944569eeede6d"; }
-    { locale = "bs"; arch = "linux-x86_64"; sha256 = "75d23c5580bddcaf36be0b93b07ce01470f9e00d645232a1cee730162e497c62"; }
-    { locale = "ca"; arch = "linux-i686"; sha256 = "8fa647980e378e9b4ec504d77e2001899378be6c545789870d7a36006ae32ce2"; }
-    { locale = "ca"; arch = "linux-x86_64"; sha256 = "142201c60a29f823137e794a3aaf2c2e1fcab364a781ca629ced86ac64b35058"; }
-    { locale = "cs"; arch = "linux-i686"; sha256 = "97a66e32326b37ce45d76d25aae9fc57de2d8ec634d6a517f2f5db6201d35387"; }
-    { locale = "cs"; arch = "linux-x86_64"; sha256 = "62007a035b91703fd6d0c526c9e95bcb848a9cf678c7a4a534cb074aa2596052"; }
-    { locale = "csb"; arch = "linux-i686"; sha256 = "e956b12aa5410c3fa2596626c3cb7d60f19a58b98021bdcb9169b5439225bc1a"; }
-    { locale = "csb"; arch = "linux-x86_64"; sha256 = "ea4d564b13ebea80554d70efb27db347ddac906296322a45069bd040d1e81817"; }
-    { locale = "cy"; arch = "linux-i686"; sha256 = "1e8e59e75d5f05a8aaf1f1febaafa9c49a661b281995439afd76b20bbe9c30cb"; }
-    { locale = "cy"; arch = "linux-x86_64"; sha256 = "7821ad61a19ae0b5604c89bc78ea3c76654cccca133b6fd2944c7f269824bcb2"; }
-    { locale = "da"; arch = "linux-i686"; sha256 = "6e42a6aaf3cef93e23af6fe43289a5924b6587582824e962f9ca08fbe48300c3"; }
-    { locale = "da"; arch = "linux-x86_64"; sha256 = "327b641bf35ada96f5ab8689fa64354ea0ad88980b0393748a9ef604fa819db4"; }
-    { locale = "de"; arch = "linux-i686"; sha256 = "157c32a5927a97a2cc32e8dea2d4415bb0315976874ec718defd90beb5c2df9f"; }
-    { locale = "de"; arch = "linux-x86_64"; sha256 = "2f5f86bc56748f9ea55fe3da01c94dbdf4631cde8858665e5ba1822cece45866"; }
-    { locale = "dsb"; arch = "linux-i686"; sha256 = "d26bb82b803c136d1c532c9dcef4975a4ad8b90ac7339d365de17c2f4dcc8396"; }
-    { locale = "dsb"; arch = "linux-x86_64"; sha256 = "0db8fe10ef4397a344d3ce2318fed1ae19ef0937feb31779ec9e05435ef2f336"; }
-    { locale = "el"; arch = "linux-i686"; sha256 = "f6b4bfaad1919aa9d87fb5910b4eee63d4809028e63173c7da060125ebcc7f1f"; }
-    { locale = "el"; arch = "linux-x86_64"; sha256 = "ccb1179bc2818451802b842fe4d250cbe697ea3d25a398ea0c158ff0392cb111"; }
-    { locale = "en-GB"; arch = "linux-i686"; sha256 = "5bd51b76b313cf388faa5034b204b267aed184cc9118af02cec1a2614a6bcd8e"; }
-    { locale = "en-GB"; arch = "linux-x86_64"; sha256 = "7c094ffd50965542f4f9a0f2d89f003a6de5698f86087c3851925410f4310b64"; }
-    { locale = "en-US"; arch = "linux-i686"; sha256 = "56ba7069dcd2f026e7a21867ab71e1fce462031d3fea77d180ee922eb1c96239"; }
-    { locale = "en-US"; arch = "linux-x86_64"; sha256 = "0fe72a6ae7ca8e3d0338d270c40b7ac25064c1860c928feda2d56e27d9953f04"; }
-    { locale = "en-ZA"; arch = "linux-i686"; sha256 = "7516288f240f06743e2da60c7aa8e6827e8fbca97fe9a3cbe840819318980877"; }
-    { locale = "en-ZA"; arch = "linux-x86_64"; sha256 = "d1b014ca3b025092113a3e1a20a2f55e0a6fe0c859ad9230c18d8f8e10c8503b"; }
-    { locale = "eo"; arch = "linux-i686"; sha256 = "bdd6b3013fa124a31e19cc9dc8bd2f24c93ee4903a423508766d7f96fbde694f"; }
-    { locale = "eo"; arch = "linux-x86_64"; sha256 = "09b271254fdb988d7fb3616083446f43574477be2fe4f0e21a11b3d079ee9e5f"; }
-    { locale = "es-AR"; arch = "linux-i686"; sha256 = "84d19d4bb154ea91d46a54d009b5511a930442c5034c6bf53b094402eb219992"; }
-    { locale = "es-AR"; arch = "linux-x86_64"; sha256 = "3edd6f759d628a6bad0b647fc2a127e55116e1049b53d86757c1b8fe1328f211"; }
-    { locale = "es-CL"; arch = "linux-i686"; sha256 = "36ee3cc522c569319f4e816df491b275c1530ec5707ebbb313ce60e418637620"; }
-    { locale = "es-CL"; arch = "linux-x86_64"; sha256 = "d8c84e6bc33303d05965b6ddb9f9a72e7de6e1fa2e6e8b105c61b81f3f35478c"; }
-    { locale = "es-ES"; arch = "linux-i686"; sha256 = "f2aa92af598a90dc21161ab95bda830ad89c29182e1e262113c29b7acbe6b3a5"; }
-    { locale = "es-ES"; arch = "linux-x86_64"; sha256 = "e5b66be434230e37a1661e0422a9942dae346c880f841bad6ad101e7e5ed5376"; }
-    { locale = "es-MX"; arch = "linux-i686"; sha256 = "f4b39f3e2fffb68b1c66e4943264639b1c6afa615eda79bb78b88057f35a1376"; }
-    { locale = "es-MX"; arch = "linux-x86_64"; sha256 = "0f1bc004a2c98b253ac634bf371fca13ee6a5e498e6eb376e24ee400cad75e5d"; }
-    { locale = "et"; arch = "linux-i686"; sha256 = "883214b39282f169e265fa42d798f3959528f85c65bdade8cd5e12a1a945ceac"; }
-    { locale = "et"; arch = "linux-x86_64"; sha256 = "f3a87f5de4e672f2f8b759b93a45c03b9a26d67551791b7c3f5fdfdd0a04744d"; }
-    { locale = "eu"; arch = "linux-i686"; sha256 = "a538ffd093dcd0137be049278a6125716af9577b32840add1230b89e38514db9"; }
-    { locale = "eu"; arch = "linux-x86_64"; sha256 = "6ae911f5433200b339dd1b78a22aaf2dc7d1609ab75dbcc660fce7b31dd60c8f"; }
-    { locale = "fa"; arch = "linux-i686"; sha256 = "7484faffb8551f1a60638de86cc527fc1a99165b538883a70ab18ad07cda309d"; }
-    { locale = "fa"; arch = "linux-x86_64"; sha256 = "4ff47f6b0f235971c567394b12056325b1c423f119477d4fd8ed60a00a3334b1"; }
-    { locale = "ff"; arch = "linux-i686"; sha256 = "50339609e976d5b35dd88c4406ae2d610a92892f2e55e2d05f7db93c3f13e608"; }
-    { locale = "ff"; arch = "linux-x86_64"; sha256 = "c5f90ff31c06ffe641cb9e6fec385bd5d1a9f063b97f2f7c8986cf5e365efebf"; }
-    { locale = "fi"; arch = "linux-i686"; sha256 = "571ae07782d95f1b691779d6b9a71e2e6d3be91bc4cfb2662966bcb840f30881"; }
-    { locale = "fi"; arch = "linux-x86_64"; sha256 = "849063e928612900d52e95b52cf7b4ffa186ee6df959ea3ec9f153ce7f442980"; }
-    { locale = "fr"; arch = "linux-i686"; sha256 = "0274a72ede8faaa658651be865d33fef1904c68c4501ab383ee492d0281ad133"; }
-    { locale = "fr"; arch = "linux-x86_64"; sha256 = "9f3733044feb5a6c19e0622428e8d1d032966d5e49963f59fe58de4216798ce9"; }
-    { locale = "fy-NL"; arch = "linux-i686"; sha256 = "5f9149298e7cbfc6ca4abb10858af8789d777572b070694d30103fd1dcb6d9bc"; }
-    { locale = "fy-NL"; arch = "linux-x86_64"; sha256 = "67807af6cda3d5136a2d131d7169027950a758041cb5df1ec6911449b19b255a"; }
-    { locale = "ga-IE"; arch = "linux-i686"; sha256 = "8dd5fc133adb3bb20ca6f307e2e0aef69c88cf56210d92e76c4312f4984193f8"; }
-    { locale = "ga-IE"; arch = "linux-x86_64"; sha256 = "6ea0fc118027adacee7cb48b71945b2427eeb6e288ad8717315632a4cc62d93f"; }
-    { locale = "gd"; arch = "linux-i686"; sha256 = "ee5cd794f90c214b629b2856693825a2a57fb7ef79455bd3187bd435e0cdad70"; }
-    { locale = "gd"; arch = "linux-x86_64"; sha256 = "3177774aec0824895e7674fc8437dc6e6aef7c0a6acf4a28758fe67616e7b432"; }
-    { locale = "gl"; arch = "linux-i686"; sha256 = "b56fa1a8c7fb8e85682b5b542c14a3425648ecea9c2ba6e63dc8d60b1aa1faf0"; }
-    { locale = "gl"; arch = "linux-x86_64"; sha256 = "c091f8f859e964f705af1d0ee825d2f6610bdc84960c239cf90a09d929f2a490"; }
-    { locale = "gu-IN"; arch = "linux-i686"; sha256 = "29cec6a0b622250b06d15936dabc23e423e5cbaa81565ff45ced2f3df3c0fd95"; }
-    { locale = "gu-IN"; arch = "linux-x86_64"; sha256 = "d4d6d14eaed38b6c36f02c2d5c35b128e0e516599273a5823c7e0616508ce254"; }
-    { locale = "he"; arch = "linux-i686"; sha256 = "302b072acd5781f8fdf4973adf8e57ba77f2780f3f825ecb9888e380db6e94b7"; }
-    { locale = "he"; arch = "linux-x86_64"; sha256 = "94b0393f7f05f8adb578b71f57383ee86b1ef5a7eb71eca27c18123383808c69"; }
-    { locale = "hi-IN"; arch = "linux-i686"; sha256 = "6ba13b390fe6c2d6840dc21f751bfe457bc5d8f6827b85ee01389260e0cdb46a"; }
-    { locale = "hi-IN"; arch = "linux-x86_64"; sha256 = "5b3fe730fd845d0243d3898666667c4e272131a4d8648d32c327eba0469fe7f2"; }
-    { locale = "hr"; arch = "linux-i686"; sha256 = "ae44f45b29c5e4fe6a4ef2ea72cdc3aaf14965a29fed368b04ae7cd8a92bf2dd"; }
-    { locale = "hr"; arch = "linux-x86_64"; sha256 = "bf2d01a32aa329c3d397cd99a1760bdf030dd19b326ae86def58306273cae10d"; }
-    { locale = "hsb"; arch = "linux-i686"; sha256 = "67e4c3c1af2936738a72eb3504f4b275d7ba946070e194d8e08ef6e9bdaf9267"; }
-    { locale = "hsb"; arch = "linux-x86_64"; sha256 = "54248919e867397841eb019cabda8863105c77e174b9068457adbec1047a8274"; }
-    { locale = "hu"; arch = "linux-i686"; sha256 = "70c3514e65ab5c3f43c15decb8d4449bd64ba7e208bce33ca4973864b148b6f0"; }
-    { locale = "hu"; arch = "linux-x86_64"; sha256 = "4a51bd32b767c9afc10b46f919d7479e84b01875f07c2d842384b4e1bbb2e5fe"; }
-    { locale = "hy-AM"; arch = "linux-i686"; sha256 = "c975c061620d8e7f5a92fd494f685a02766f1f5635fe6ef02e109a2174b3aa96"; }
-    { locale = "hy-AM"; arch = "linux-x86_64"; sha256 = "53141887f132b4a4aa0009fb3bbb8289e28ba8bab7fe4abee5c3dea6f25bc028"; }
-    { locale = "id"; arch = "linux-i686"; sha256 = "9be43437ab640b3377656ab05464109bf5236d30ab013153499338305be24d1c"; }
-    { locale = "id"; arch = "linux-x86_64"; sha256 = "f28a559158abe7828818ada3660cea45858fb4bbb5c7c965d50172aed6b57318"; }
-    { locale = "is"; arch = "linux-i686"; sha256 = "8cad7f61c5bf93153cf8a753d6728f24b05ad3c9caedeb89be904bc5cd20d0da"; }
-    { locale = "is"; arch = "linux-x86_64"; sha256 = "1bcb9b41870ada250e219334536f06820a0e098b731ffede11e97e4b912dc95e"; }
-    { locale = "it"; arch = "linux-i686"; sha256 = "c629855ed0665f50a11addd9dc46169b157f5c63f009aac8e6fc53c73ff6e409"; }
-    { locale = "it"; arch = "linux-x86_64"; sha256 = "47b110c9e2ebad4d6424ac4598c5f29761d0384582e31671507f300d5eb11bda"; }
-    { locale = "ja"; arch = "linux-i686"; sha256 = "7ba5c63d79e94cc636f964187a226134be4257c2f9bf7fa881baa0e53b7f531b"; }
-    { locale = "ja"; arch = "linux-x86_64"; sha256 = "b1205702937cb544b98e2bc9a35f71328c32a40ac2ca4b6c231157fa08564986"; }
-    { locale = "kk"; arch = "linux-i686"; sha256 = "b67a43bdca1b2d92d786386e307c8a04239653f93320e9581a833db8fa8e5236"; }
-    { locale = "kk"; arch = "linux-x86_64"; sha256 = "ad75f04c57d0e886a3d3eb9bb8458f20397aeec3dec4f1e5334e11348a5abd17"; }
-    { locale = "km"; arch = "linux-i686"; sha256 = "e62236aab5654a5a13b2bfcabbddb4630c0e9f830a7857f47f666685abc461f1"; }
-    { locale = "km"; arch = "linux-x86_64"; sha256 = "5c5268fb4f327dc5c1a0d49dac2e01c960af39e5a111452568ee7a209dfd300c"; }
-    { locale = "kn"; arch = "linux-i686"; sha256 = "d3642db04d2a5dd4966246ec90db11da5d935cefe894b628d045d445f85071e9"; }
-    { locale = "kn"; arch = "linux-x86_64"; sha256 = "f459832390ca8abe57f0a2cb6bbb22690c46ca63817cbb1eb98f3bf7a2287e7a"; }
-    { locale = "ko"; arch = "linux-i686"; sha256 = "2a469858efe995daae8f397a17751a6b833ad972b1ecf23e8a27112a46ceeee8"; }
-    { locale = "ko"; arch = "linux-x86_64"; sha256 = "6b82ac2b074ea8d4214de532b0299b176d506f4876e134feef7907484d5dad54"; }
-    { locale = "ku"; arch = "linux-i686"; sha256 = "5ba920b20ceb66cb57456868cbac838a543a25cdde76ef84f4a201e1f6efccff"; }
-    { locale = "ku"; arch = "linux-x86_64"; sha256 = "777db2c1bc693aa2800eb64f976e07c89b42a95669127e55262c175c4aa180a6"; }
-    { locale = "lij"; arch = "linux-i686"; sha256 = "203cfc63f2aa60fa65e0ff7b22a80cad828018244aef1ae382f6bea6f6bfb8b1"; }
-    { locale = "lij"; arch = "linux-x86_64"; sha256 = "2c157f1eb7a7528fe2241c4ef5a35e15e6e312ca0133977a48d999550d46db98"; }
-    { locale = "lt"; arch = "linux-i686"; sha256 = "fa76ae18bf7486c37eb7f590d70fda16834208b1ef4e14dc7e8c371eea660f33"; }
-    { locale = "lt"; arch = "linux-x86_64"; sha256 = "29c837991eb865581d0bd27b7e52833fe6b872883dbbdac116d100d63def3a6a"; }
-    { locale = "lv"; arch = "linux-i686"; sha256 = "6e4e5a4daf7743adc8bdc78e825769e078509f9787e580e9d5d84398a1cdac3d"; }
-    { locale = "lv"; arch = "linux-x86_64"; sha256 = "d63f027a2934aa04b2198f4d62542e5f568bc684bb5c602748a44b428f7e6e7a"; }
-    { locale = "mai"; arch = "linux-i686"; sha256 = "7a3f3e3a4b85f914de3814b2da74aa93f5630023cb53684649fdcf46f37aa978"; }
-    { locale = "mai"; arch = "linux-x86_64"; sha256 = "45fc7b4abe9d2c652ea0395e1d7bb021d032200adc9dc1f83c36462c1192a279"; }
-    { locale = "mk"; arch = "linux-i686"; sha256 = "afc6a002f1eca62ba338c1fee69c9e27434eafeed1ccf6020cb9d9346a256e74"; }
-    { locale = "mk"; arch = "linux-x86_64"; sha256 = "2c9f7dce0f637690c896f90db809de35f33eb816e1054809c8fd57cb1ff89b5a"; }
-    { locale = "ml"; arch = "linux-i686"; sha256 = "2eb7ee77b50f421d92fa982c69b1af7e196fca0e62db108bf3eddb128d182cbc"; }
-    { locale = "ml"; arch = "linux-x86_64"; sha256 = "edc6c1b07b6ef10d8c48760161fc032987d61fe166bb4382694abc39c1ac6492"; }
-    { locale = "mr"; arch = "linux-i686"; sha256 = "cecb7e8faebff8d4fa0847ab46aa761d068eae09fd2a97f3fec134e8e0583d6c"; }
-    { locale = "mr"; arch = "linux-x86_64"; sha256 = "435279d88d33a020d49b80caf370412ca9e8808de5a68594d700852cdadb0514"; }
-    { locale = "ms"; arch = "linux-i686"; sha256 = "1e523b4106a99c9bc094a952b7dba557b56158fca6402b1df07f3d7ec99ff404"; }
-    { locale = "ms"; arch = "linux-x86_64"; sha256 = "dd2633ec8d6d92031970df7311b42c7ced3499d6166d52a679b0014479740941"; }
-    { locale = "nb-NO"; arch = "linux-i686"; sha256 = "59b95b9f114ee3a6cfe5fc3ffc2b152a263e05b2552b62d499d5170b27393c3c"; }
-    { locale = "nb-NO"; arch = "linux-x86_64"; sha256 = "7b42799d3c406f2651d4309b8c08ced01bcd01802cb15a6f7bddd920bb2f2d57"; }
-    { locale = "nl"; arch = "linux-i686"; sha256 = "144e551ae7a1d48dfe1f130d501847c0453172ecf0b418f5c0d7cae1e9d1aaf7"; }
-    { locale = "nl"; arch = "linux-x86_64"; sha256 = "07e4a98cd2e84bf4bfd4110481d0b5a87e39b14c9f7e9d4b392fe6952d572559"; }
-    { locale = "nn-NO"; arch = "linux-i686"; sha256 = "b89d1c28f78e39c8027d63d609b60b1a20c0777d55a86f710ca02074bd9a16f0"; }
-    { locale = "nn-NO"; arch = "linux-x86_64"; sha256 = "b241f874e084d8ed8c38a906e3687bc83a28a817afb31cf65838db31e44a2bdf"; }
-    { locale = "or"; arch = "linux-i686"; sha256 = "024d3224aebfa5aa6a86d0f0e3856622b4a4ff1a04b17ed286600cfe8cfe1781"; }
-    { locale = "or"; arch = "linux-x86_64"; sha256 = "1a127ce2ca6b56352d30ca356d5f18d1aeefceaf72e6509c4fa75cfc17bca270"; }
-    { locale = "pa-IN"; arch = "linux-i686"; sha256 = "6e7ec4cc030b798cfed65663f5e51501fd7b92b2e6213702a84c0d7f12117f26"; }
-    { locale = "pa-IN"; arch = "linux-x86_64"; sha256 = "a76af2cd028cc8ecc0226ba6a3d5b55d5feb2a6a256719bc5c458a4b3b77d3b2"; }
-    { locale = "pl"; arch = "linux-i686"; sha256 = "50402c57d2edf5d9b89fc32e8ce679810642833d111a8c12fcd2a23a145ab003"; }
-    { locale = "pl"; arch = "linux-x86_64"; sha256 = "655019f6dcafa423a7ef01034583629977ce2cb13df464ec11e6009de47f050f"; }
-    { locale = "pt-BR"; arch = "linux-i686"; sha256 = "7f07fc8dfd6ea4229dc84f22fc26697b3fc33016dc1287cb8682241b739e108e"; }
-    { locale = "pt-BR"; arch = "linux-x86_64"; sha256 = "ba35d4c99400c808b0024322e84f6135df9b735edde0875eec8ec1c26f2a6c5c"; }
-    { locale = "pt-PT"; arch = "linux-i686"; sha256 = "ccade8aaa6302370a030998a1818ff2fd2747062ccbf3fffddb25fb1109bd533"; }
-    { locale = "pt-PT"; arch = "linux-x86_64"; sha256 = "eeea187e6ad181aa4d7cfabf9e2db78908c208bef8ec5adf4b1b527270a7b48c"; }
-    { locale = "rm"; arch = "linux-i686"; sha256 = "d2173070d9daaaad3ef2935f5601d2ce9961c23c546accd617d17ec2d5b2ba0d"; }
-    { locale = "rm"; arch = "linux-x86_64"; sha256 = "7a93204e7c736b26b65a22798e8ab2ca829537f70c2d936af4125331d8f8455b"; }
-    { locale = "ro"; arch = "linux-i686"; sha256 = "74a1d2c932d8436d6e2c5d01663cce9785f011347ca1605879e512967a8e7308"; }
-    { locale = "ro"; arch = "linux-x86_64"; sha256 = "bef22dc64cae3bafc08a46b8f6064ec85a83bfbc8cd1b3595ad8831711d8139e"; }
-    { locale = "ru"; arch = "linux-i686"; sha256 = "8ce3b29c3b80d6ba33b39d404f01d79de6e6a49ca255aafcf743cba9fa983d1d"; }
-    { locale = "ru"; arch = "linux-x86_64"; sha256 = "c7e066fd36288a815271db8629114826c59d81cc1fc1f48aaa8ac724762e2f9d"; }
-    { locale = "si"; arch = "linux-i686"; sha256 = "f5715df525e3b9a955e9d313d57b8c30f321033a142a0f3c99b456034f8fc96f"; }
-    { locale = "si"; arch = "linux-x86_64"; sha256 = "405c25a0a7f97c1659bc9b3569e3b955768148221526ea6250a23be494ae3043"; }
-    { locale = "sk"; arch = "linux-i686"; sha256 = "5eecd02a8002adabd33b8578896a6a075d0c5b0ce8215f697ab307ddc3df3ea7"; }
-    { locale = "sk"; arch = "linux-x86_64"; sha256 = "29980d7423427533ce3c233fcb06cebb0d752a1c542a68e53bda586262eb5cec"; }
-    { locale = "sl"; arch = "linux-i686"; sha256 = "e1c4ba3950d30ffc7e47b05c0a927a985fd7f10d7f57ba5cd1b575b81966164b"; }
-    { locale = "sl"; arch = "linux-x86_64"; sha256 = "ea3514f639d87f1ef3ba27e0fb3c127c08a35c788f516f4ceba3a8638c29e08f"; }
-    { locale = "son"; arch = "linux-i686"; sha256 = "adc7a55e580ba40076b72d920fc28db79a4431ea54224094ca5751ed72d91658"; }
-    { locale = "son"; arch = "linux-x86_64"; sha256 = "6b9e9ca230cf9039d139a6d3f306a65925a751777770f6869353acbd359fa471"; }
-    { locale = "sq"; arch = "linux-i686"; sha256 = "7dcbacd3fe94ac7c701f0d0c49b6d8a4cd1798c5fcfabe9bc8f3ae1a873ee7ce"; }
-    { locale = "sq"; arch = "linux-x86_64"; sha256 = "80397bc7548c369e5fbeb1c989554a53fa2b0cc9db308429dd781ea0b75a85fe"; }
-    { locale = "sr"; arch = "linux-i686"; sha256 = "16abda825faf32fdd185e7a69423e11b2a09c6480a24d30f19ef612dfe05afc3"; }
-    { locale = "sr"; arch = "linux-x86_64"; sha256 = "cd565e7e42bb823eaff6c7ef17cf60d86bc0d4d68ab98ece7531a0d496ed073a"; }
-    { locale = "sv-SE"; arch = "linux-i686"; sha256 = "a761e12ddbccd94a557d3529e92d9bf1990cece06893d4991e9286fbf6f3b907"; }
-    { locale = "sv-SE"; arch = "linux-x86_64"; sha256 = "f7675ea5711aa8e6a6779bccf81696fd7bdb001d1cac5f208d6743204dad3183"; }
-    { locale = "ta"; arch = "linux-i686"; sha256 = "90577b77862ca51d5e9df3b9e6750ecede699593c9946fef5f87881e4dec0c6e"; }
-    { locale = "ta"; arch = "linux-x86_64"; sha256 = "b556f9c7cef146ae81fe30a99cd0b9eb12c4681a9fce1c81011f0092ace47062"; }
-    { locale = "te"; arch = "linux-i686"; sha256 = "ac81690021daba8da57ebc49a54f79b1b233117cf46612c0c07c70849ab4163e"; }
-    { locale = "te"; arch = "linux-x86_64"; sha256 = "adf3cc27cd200b4df594a945e4538e38f65f9895385bc49244743868c677ebd8"; }
-    { locale = "th"; arch = "linux-i686"; sha256 = "ae101ee9784b189fa204976c8b8603c1dcb2b604b52b53af4d29aa6a92b6e8a8"; }
-    { locale = "th"; arch = "linux-x86_64"; sha256 = "a4f541a54938f31b4eed835df9d53838481777e6a2ece713e3cf23f567f58d05"; }
-    { locale = "tr"; arch = "linux-i686"; sha256 = "501195c20e8746c6c5f70242fe81835d33ec3b0fb0b4b77f6f2b96467621fa26"; }
-    { locale = "tr"; arch = "linux-x86_64"; sha256 = "4b8df79bb66e5c81a55774084fec1ee0ebd9f91047222f119bf3bde52eea914e"; }
-    { locale = "uk"; arch = "linux-i686"; sha256 = "0a606fa0909ca0c91e5617006197965a5c397a33fcbe312e6676889e877637fb"; }
-    { locale = "uk"; arch = "linux-x86_64"; sha256 = "2d870660b8ebadaff5dfab55d1dd97ead12a2df25efa47b462a292e9feddca92"; }
-    { locale = "vi"; arch = "linux-i686"; sha256 = "a9957cc161bdcbd377e803f2219099e20ecb43dc02492c32f8080a091599d173"; }
-    { locale = "vi"; arch = "linux-x86_64"; sha256 = "1d5e6a3ceae34a4663c59cee72513d28fa66e77d186281b6820e53efeb8e9f5b"; }
-    { locale = "xh"; arch = "linux-i686"; sha256 = "2dcfafaa0a113266277f0a32aa55fff5a3b0b751f21329055b17776ca612985e"; }
-    { locale = "xh"; arch = "linux-x86_64"; sha256 = "4dfa7903ab2c58d174c81717046366323e9617b70ff166a186c1ff988cc752f7"; }
-    { locale = "zh-CN"; arch = "linux-i686"; sha256 = "9d3ce4c7977583f59bf328dbaba0363853d2f3f190f97b2749bafd457775a62a"; }
-    { locale = "zh-CN"; arch = "linux-x86_64"; sha256 = "31c9fde5a171e2497d2af71c4fd993dcbc300e85b398660ba8f53011da5687a4"; }
-    { locale = "zh-TW"; arch = "linux-i686"; sha256 = "5f15e3e8b475bbba68b63acf5c21733e2966aeaa95f4f30f40ecf0fc0b25c291"; }
-    { locale = "zh-TW"; arch = "linux-x86_64"; sha256 = "605dc1bab6ce5c8ed096693fe3f7388fab6be1ef7c1e7ec0008bbd89f798f918"; }
-    { locale = "zu"; arch = "linux-i686"; sha256 = "c1139d827de57f8a75cabf62e6d642e11340b46cac174909a7a101d0940f5557"; }
-    { locale = "zu"; arch = "linux-x86_64"; sha256 = "e3d0997d25a113adf08762ed23061fc97e2017c07b52602eb1a9391d2729d5a4"; }
+    { locale = "ach"; arch = "linux-i686"; sha1 = "e1b6b4e782cc99248dcb84a898c8824c131bdc8e"; }
+    { locale = "ach"; arch = "linux-x86_64"; sha1 = "ba07680e873229dad8826b7d2293488fe7c19c84"; }
+    { locale = "af"; arch = "linux-i686"; sha1 = "f85a2d68b41f70881aefee42c94907e33972d7b1"; }
+    { locale = "af"; arch = "linux-x86_64"; sha1 = "039398324c9659e73a1ad547b564704a36ba8295"; }
+    { locale = "an"; arch = "linux-i686"; sha1 = "22f2d89e24345e1b64157b8259b119775bd1e196"; }
+    { locale = "an"; arch = "linux-x86_64"; sha1 = "484ea962a161fb696918c11cd646011c55fb235e"; }
+    { locale = "ar"; arch = "linux-i686"; sha1 = "cc6ebd448ce1f6cb14db682c07e515d6214e3956"; }
+    { locale = "ar"; arch = "linux-x86_64"; sha1 = "7dc831f88d619464a6cf2ca24219a20d525e1d0b"; }
+    { locale = "as"; arch = "linux-i686"; sha1 = "cb32c1258c9a0d6a7b032b5136790c8bc4f8e43c"; }
+    { locale = "as"; arch = "linux-x86_64"; sha1 = "dfecbd4666dd2d384e996608631158af40b41674"; }
+    { locale = "ast"; arch = "linux-i686"; sha1 = "693ee652ad55007d654252c417bdfd486dccd145"; }
+    { locale = "ast"; arch = "linux-x86_64"; sha1 = "5c33dd960d8eb566a49e7a0b7600bf5054af938a"; }
+    { locale = "az"; arch = "linux-i686"; sha1 = "a52f9c25ae156e62c4a0959ec01ff31f66de4332"; }
+    { locale = "az"; arch = "linux-x86_64"; sha1 = "adbc468c2c3ffce83458bd29b0a605a4a6273887"; }
+    { locale = "be"; arch = "linux-i686"; sha1 = "a013656cb85943dc8469daa0298ddd7e0ee4682b"; }
+    { locale = "be"; arch = "linux-x86_64"; sha1 = "4f04b530649eacddcbe48806fd1815fbbf1a3361"; }
+    { locale = "bg"; arch = "linux-i686"; sha1 = "7a5b9dfa70ece3b7cb895c6600cf989a432b4cde"; }
+    { locale = "bg"; arch = "linux-x86_64"; sha1 = "46687fa79750e25f163c2ac3941d4f2e213d1e7d"; }
+    { locale = "bn-BD"; arch = "linux-i686"; sha1 = "db3e65d41e252ddd7c51d65cad2c7e5c80fb0782"; }
+    { locale = "bn-BD"; arch = "linux-x86_64"; sha1 = "205fa9e3d52f20cd869891911e98d486237e1a76"; }
+    { locale = "bn-IN"; arch = "linux-i686"; sha1 = "5c0ceee6ff9dce06132dd8f7cef56fd178e87a1f"; }
+    { locale = "bn-IN"; arch = "linux-x86_64"; sha1 = "e3a668d6fc323f97d0ab8b46712dfc88925e8446"; }
+    { locale = "br"; arch = "linux-i686"; sha1 = "23c52addf555fc62af27628e594d324f18160035"; }
+    { locale = "br"; arch = "linux-x86_64"; sha1 = "6ce59d6b5411f014b2ed14ceda09a4a5f27358e2"; }
+    { locale = "bs"; arch = "linux-i686"; sha1 = "7423e79d4f2d3604f68a066783e9d470685826db"; }
+    { locale = "bs"; arch = "linux-x86_64"; sha1 = "fcb03615963e54376d21d89c60109d194789fff9"; }
+    { locale = "ca"; arch = "linux-i686"; sha1 = "25cb403c0fe6bc149d3a718d69c4bec683df94fd"; }
+    { locale = "ca"; arch = "linux-x86_64"; sha1 = "7e10909c129de94be7a64907193dcaa4c3531c51"; }
+    { locale = "cs"; arch = "linux-i686"; sha1 = "f6528c004b0323b9a52cff7535f32e0229d139a6"; }
+    { locale = "cs"; arch = "linux-x86_64"; sha1 = "071e6d0b32e6a3585c942f7e11842d5db57adbbf"; }
+    { locale = "csb"; arch = "linux-i686"; sha1 = "782c2ba62e1d079299238bbb2aa8190c6eb41681"; }
+    { locale = "csb"; arch = "linux-x86_64"; sha1 = "6818ba5631efc3efdc24231a03cd9a4b55dab04f"; }
+    { locale = "cy"; arch = "linux-i686"; sha1 = "a1cc892cfcd6d6572b5a1f6dcb684e03e9582297"; }
+    { locale = "cy"; arch = "linux-x86_64"; sha1 = "6702f810da30f676d2f0b7365e473ad81f39aa9f"; }
+    { locale = "da"; arch = "linux-i686"; sha1 = "8415cb1ab7b8bef235f2726664cf3254de8e286b"; }
+    { locale = "da"; arch = "linux-x86_64"; sha1 = "b4bcbfa134ada1bfc218378a7b1d1edf424d3420"; }
+    { locale = "de"; arch = "linux-i686"; sha1 = "6bebc9b37cf2d57d7b0e28f6bc6911a42537dbee"; }
+    { locale = "de"; arch = "linux-x86_64"; sha1 = "014b95cdc3924c9add184af31f179d1814371ad7"; }
+    { locale = "dsb"; arch = "linux-i686"; sha1 = "149c90bf31c2fc88e93d95930a3d15a7b3365144"; }
+    { locale = "dsb"; arch = "linux-x86_64"; sha1 = "6ee4530b9c0f266776f240a99a9451dba963dc24"; }
+    { locale = "el"; arch = "linux-i686"; sha1 = "77f006f51ac749c96f9bd75f075969a631d07ac1"; }
+    { locale = "el"; arch = "linux-x86_64"; sha1 = "387712095968df10d9edc8f794f26ef85c901a6f"; }
+    { locale = "en-GB"; arch = "linux-i686"; sha1 = "8959d29c978ab8f8c1265dfa2f4f424bb245d1b0"; }
+    { locale = "en-GB"; arch = "linux-x86_64"; sha1 = "b61c9da7d76af1ea63bf16cab348dc9d592f6e3c"; }
+    { locale = "en-US"; arch = "linux-i686"; sha1 = "ab0cf75890083df8593c23c937dbfa8c7988e521"; }
+    { locale = "en-US"; arch = "linux-x86_64"; sha1 = "895885efbed62cb1d1a4be7304c4a395d570e8db"; }
+    { locale = "en-ZA"; arch = "linux-i686"; sha1 = "63a34be4ad2f0532cbc94c275d3c89ed55c0dcc7"; }
+    { locale = "en-ZA"; arch = "linux-x86_64"; sha1 = "0db1a9f6d67a608be4113349f248fd37a58bee77"; }
+    { locale = "eo"; arch = "linux-i686"; sha1 = "685ce0afafcb801f9d9f6e81e4c09a8bf404e011"; }
+    { locale = "eo"; arch = "linux-x86_64"; sha1 = "8f58307b0202559207091a1746d5108db47a8d7e"; }
+    { locale = "es-AR"; arch = "linux-i686"; sha1 = "c5a29c18c8aa6ed6f888479a2196abb25f311dc8"; }
+    { locale = "es-AR"; arch = "linux-x86_64"; sha1 = "e270ff30b5c6ae87cc8d6934eb397f88ff2c2aae"; }
+    { locale = "es-CL"; arch = "linux-i686"; sha1 = "eb7354df9f3a3c451cc220611585bf422b02bd23"; }
+    { locale = "es-CL"; arch = "linux-x86_64"; sha1 = "9163707ba82bececa97c04a5ae0e37348cf76119"; }
+    { locale = "es-ES"; arch = "linux-i686"; sha1 = "c0ea4ffe1ac25a22fa155aaed8ee3165be1bd84b"; }
+    { locale = "es-ES"; arch = "linux-x86_64"; sha1 = "cb52330e724c25383585c57e0df1437a988d5e3d"; }
+    { locale = "es-MX"; arch = "linux-i686"; sha1 = "01bbb9dbc7449630cc8608db00bff7e9dbce7040"; }
+    { locale = "es-MX"; arch = "linux-x86_64"; sha1 = "0ee0c085d34b5afe5fdf2e92eebed0707e6104db"; }
+    { locale = "et"; arch = "linux-i686"; sha1 = "8979936f0f83cf885782972c2146a26a5e47a032"; }
+    { locale = "et"; arch = "linux-x86_64"; sha1 = "101f5ddf29b247dd4536918ea582f278a004c01a"; }
+    { locale = "eu"; arch = "linux-i686"; sha1 = "d34cf43d537d88960a70df078c805cae403b1d30"; }
+    { locale = "eu"; arch = "linux-x86_64"; sha1 = "3d30e7f25af70e9e713a7f769c03084d7557fb1d"; }
+    { locale = "fa"; arch = "linux-i686"; sha1 = "bba9fa0f07fabca8bd5f69c7db478a11bf6b93e9"; }
+    { locale = "fa"; arch = "linux-x86_64"; sha1 = "a5ae2df032dd21b41623ded30f4db6328c43620f"; }
+    { locale = "ff"; arch = "linux-i686"; sha1 = "929b7c37737bba649c37e5479afe6e27e6012867"; }
+    { locale = "ff"; arch = "linux-x86_64"; sha1 = "ed2b90f57322cff1fcd5609f36107d618770ef9f"; }
+    { locale = "fi"; arch = "linux-i686"; sha1 = "21a21fb4e317b914c4429e840dfaa45151f8737c"; }
+    { locale = "fi"; arch = "linux-x86_64"; sha1 = "53c823943abd8eca629a5ea8af35cb7c2d6de752"; }
+    { locale = "fr"; arch = "linux-i686"; sha1 = "930e2f5d18aba9ca8f08c48fc5f7b4d746304756"; }
+    { locale = "fr"; arch = "linux-x86_64"; sha1 = "fb69fcd5becd9f55d072dfa71813587c384f5ce0"; }
+    { locale = "fy-NL"; arch = "linux-i686"; sha1 = "7a552317cc817982833a99c2fdddf0383ffe9e93"; }
+    { locale = "fy-NL"; arch = "linux-x86_64"; sha1 = "5fd97e6ae3b630915778b5f63e5b2ddc7a4d06c1"; }
+    { locale = "ga-IE"; arch = "linux-i686"; sha1 = "276deac99b342ea7e48a8a7e4a37c0dac166857c"; }
+    { locale = "ga-IE"; arch = "linux-x86_64"; sha1 = "109c64f333812db725590af521ac82f479a0ac62"; }
+    { locale = "gd"; arch = "linux-i686"; sha1 = "381765fb66844e65e59152f617ba83e8d373424b"; }
+    { locale = "gd"; arch = "linux-x86_64"; sha1 = "84929714b589b8f142b07194dfe4699d42e3223b"; }
+    { locale = "gl"; arch = "linux-i686"; sha1 = "5fd8872eadaae658e8aa256d23cb6bbb56894d94"; }
+    { locale = "gl"; arch = "linux-x86_64"; sha1 = "315b77ddbd8770b56d66cdee273ddd9c404ab05f"; }
+    { locale = "gu-IN"; arch = "linux-i686"; sha1 = "216bb85da8aa747b2e36c5189342deef6556481f"; }
+    { locale = "gu-IN"; arch = "linux-x86_64"; sha1 = "0d935268916ce19030cd5e6c2a968a7498c4ea76"; }
+    { locale = "he"; arch = "linux-i686"; sha1 = "a38fb09e934f26fd707e06bd1fffb2689f309ab7"; }
+    { locale = "he"; arch = "linux-x86_64"; sha1 = "0c7793f6005bb4cb0505dc61294a4c8b00deb50a"; }
+    { locale = "hi-IN"; arch = "linux-i686"; sha1 = "8f704711c23cd946b0107f2264a0f70ff47edf7b"; }
+    { locale = "hi-IN"; arch = "linux-x86_64"; sha1 = "1455455d6bbb8f11ac01f1f63919a187c25c1ba8"; }
+    { locale = "hr"; arch = "linux-i686"; sha1 = "dfe9d1e50795df1b92216a438b1157e2339bd5f7"; }
+    { locale = "hr"; arch = "linux-x86_64"; sha1 = "94c205504581ae7ef1d74e58e8d67ff93169aa4b"; }
+    { locale = "hsb"; arch = "linux-i686"; sha1 = "8106b4a56efc251bb5cad3b35650f743b7249c98"; }
+    { locale = "hsb"; arch = "linux-x86_64"; sha1 = "518d2b449cd7fd308a396e4d93870702abee18f7"; }
+    { locale = "hu"; arch = "linux-i686"; sha1 = "e08dbadddb3e53ea0f060380fa0ac4cf079e9609"; }
+    { locale = "hu"; arch = "linux-x86_64"; sha1 = "b640c5bd6b5c0122dd36af498a117263197ebdca"; }
+    { locale = "hy-AM"; arch = "linux-i686"; sha1 = "dfad4ae68df5b08cd5c8849c02139ce92a425c9a"; }
+    { locale = "hy-AM"; arch = "linux-x86_64"; sha1 = "df25752e7c687a5c9f05db7e05f8f35802e183dc"; }
+    { locale = "id"; arch = "linux-i686"; sha1 = "b4b1c235e110f383ea4358dd75ebdf4f1f3dafc5"; }
+    { locale = "id"; arch = "linux-x86_64"; sha1 = "ecabee065a045b36b7c2390862f88b844126f50c"; }
+    { locale = "is"; arch = "linux-i686"; sha1 = "d6e7919b8b06161d7662f981adb0142acd7d58c2"; }
+    { locale = "is"; arch = "linux-x86_64"; sha1 = "44ffd99b3ced15e2deb160d959364f2af87fd3e8"; }
+    { locale = "it"; arch = "linux-i686"; sha1 = "7942358f6cd7714e32e0b17920d5f0dfd4f3eb3e"; }
+    { locale = "it"; arch = "linux-x86_64"; sha1 = "23e4ff5496303cea4f76edd74cc74870d0a7ec45"; }
+    { locale = "ja"; arch = "linux-i686"; sha1 = "f69fe0e9744b4b650a9f9980c2119c2fda5fed97"; }
+    { locale = "ja"; arch = "linux-x86_64"; sha1 = "5c46dd7796d71ce22eaf0ec5ee2243bb7894ab11"; }
+    { locale = "kk"; arch = "linux-i686"; sha1 = "b2fb9e0fef26fa8a1da1b22dbaa0228cef59c807"; }
+    { locale = "kk"; arch = "linux-x86_64"; sha1 = "a6512b7a75de836ab21f98a29ecd1f842d9905e3"; }
+    { locale = "km"; arch = "linux-i686"; sha1 = "50a58aaf3c46ee21f0d229b88dc535d1ea248c02"; }
+    { locale = "km"; arch = "linux-x86_64"; sha1 = "d15076c2f72ff907a0557d4b49a72220c76bb4a7"; }
+    { locale = "kn"; arch = "linux-i686"; sha1 = "5cd5246b7e826d14c26ad38575b0ae76a6a026e8"; }
+    { locale = "kn"; arch = "linux-x86_64"; sha1 = "608a4e6832a1b1277e7ce5e9d5289f28c28055cc"; }
+    { locale = "ko"; arch = "linux-i686"; sha1 = "8e9c8dce8673d12d7ae0a3f1173c7f5391b1996f"; }
+    { locale = "ko"; arch = "linux-x86_64"; sha1 = "8432758a4b2c1f181723e6a6e4e644935ceb029a"; }
+    { locale = "ku"; arch = "linux-i686"; sha1 = "d970d05882f4ee1596c23385981e73c45d489646"; }
+    { locale = "ku"; arch = "linux-x86_64"; sha1 = "2536d4c385244b069395cd4fa4b22c22a4dd2990"; }
+    { locale = "lij"; arch = "linux-i686"; sha1 = "8e1e99f31ccb661ff0c6aaddd6720089f900c380"; }
+    { locale = "lij"; arch = "linux-x86_64"; sha1 = "e462194a8418e2dead406a76e7a8d8fbf29bb3dc"; }
+    { locale = "lt"; arch = "linux-i686"; sha1 = "45d1f5215d55a69ec1dfb9e8b954e0b3a8a79988"; }
+    { locale = "lt"; arch = "linux-x86_64"; sha1 = "7e97d58cf18896082a576ebbb0b9b9994a531040"; }
+    { locale = "lv"; arch = "linux-i686"; sha1 = "2a297eb4a2e1ea6b1974cd2472296928ebd4586a"; }
+    { locale = "lv"; arch = "linux-x86_64"; sha1 = "8a3833d3c300edc5e9ce07130587af703dd9d747"; }
+    { locale = "mai"; arch = "linux-i686"; sha1 = "8bf16bb0008a001cd5a76a55d390a497402adaa1"; }
+    { locale = "mai"; arch = "linux-x86_64"; sha1 = "c6ee051a93487e6131cefcbe5b68860e2615a15a"; }
+    { locale = "mk"; arch = "linux-i686"; sha1 = "3f7f3fb903228ec6b370c91eb27efaef910e0e31"; }
+    { locale = "mk"; arch = "linux-x86_64"; sha1 = "b451879b0c1048b8ffaae0de3c288005bfefaa88"; }
+    { locale = "ml"; arch = "linux-i686"; sha1 = "2074fc632e58603dac12a3f3df0616ab15fa4750"; }
+    { locale = "ml"; arch = "linux-x86_64"; sha1 = "93ea423a4dcef3558abd066af7fb338bd2809677"; }
+    { locale = "mr"; arch = "linux-i686"; sha1 = "8a58976164ffcdef3a23c44fae7f1bc720042ec7"; }
+    { locale = "mr"; arch = "linux-x86_64"; sha1 = "d660f5eac73a6a623521473fba25b39b09b750a8"; }
+    { locale = "ms"; arch = "linux-i686"; sha1 = "f2773a4bfac3d8ce50039dac671211426fef0c24"; }
+    { locale = "ms"; arch = "linux-x86_64"; sha1 = "cfc76fc8dc01427af3a29b9cc57a287fcfae2515"; }
+    { locale = "nb-NO"; arch = "linux-i686"; sha1 = "026807fd46d017f13e6c7398c3812ca4813eaa99"; }
+    { locale = "nb-NO"; arch = "linux-x86_64"; sha1 = "d877190089552375c089b51b228ab4eb29318feb"; }
+    { locale = "nl"; arch = "linux-i686"; sha1 = "a156e3922a463672747bc83dc5891bdbbdee887c"; }
+    { locale = "nl"; arch = "linux-x86_64"; sha1 = "1cf6aaae2f04b38cf3ce70e6c65756579caff251"; }
+    { locale = "nn-NO"; arch = "linux-i686"; sha1 = "0a3c6dd527ae2c11c99451bdd5f8598de0c98448"; }
+    { locale = "nn-NO"; arch = "linux-x86_64"; sha1 = "cc7fe7d74c00d338f9908c5e7e71eacc7fc6bda0"; }
+    { locale = "or"; arch = "linux-i686"; sha1 = "fb00b646a1328a782b2bc4ac1bfd9c92253ff999"; }
+    { locale = "or"; arch = "linux-x86_64"; sha1 = "8d2dcbd26d2a265d5935898f70767833f908a20d"; }
+    { locale = "pa-IN"; arch = "linux-i686"; sha1 = "f363521b297a9874af18a50c0c04e2f56c1cf13e"; }
+    { locale = "pa-IN"; arch = "linux-x86_64"; sha1 = "88afd48ff51be3210efe70fbd3524dffca3172e4"; }
+    { locale = "pl"; arch = "linux-i686"; sha1 = "797191679d5e6ebf32978cbe3b52fbaf4c125452"; }
+    { locale = "pl"; arch = "linux-x86_64"; sha1 = "378b0a454ff9da34c6fe9ebc9e2c223fb91dc05b"; }
+    { locale = "pt-BR"; arch = "linux-i686"; sha1 = "c7aa06a5d8e8dfec30a083149a8f1260574ebbce"; }
+    { locale = "pt-BR"; arch = "linux-x86_64"; sha1 = "efba16a5afca915c722f79ea51d1e5d1c0d0c947"; }
+    { locale = "pt-PT"; arch = "linux-i686"; sha1 = "faca37c1edafedef9226b8d81d2a2d7d5b27d89f"; }
+    { locale = "pt-PT"; arch = "linux-x86_64"; sha1 = "7d48464728463861f40a7ee47045ea0963a9b5f3"; }
+    { locale = "rm"; arch = "linux-i686"; sha1 = "b39b810ba5f02b6960253906b625688610fa7628"; }
+    { locale = "rm"; arch = "linux-x86_64"; sha1 = "b7143825345f7638289906bd2bb1836dca927d16"; }
+    { locale = "ro"; arch = "linux-i686"; sha1 = "0a7842c76436421858b17d9ef01b82fbf2c8a718"; }
+    { locale = "ro"; arch = "linux-x86_64"; sha1 = "2206d41c2b413ea5ed4ca6e2ad61ed484d386490"; }
+    { locale = "ru"; arch = "linux-i686"; sha1 = "10d6b3b93cec1f34426f6dfb6903c9f42a8c639c"; }
+    { locale = "ru"; arch = "linux-x86_64"; sha1 = "4b0aa69bf6b876a4d7ad65a8b9e1ce5df42a7b8f"; }
+    { locale = "si"; arch = "linux-i686"; sha1 = "343eb84976865028b80048c6ef253002f16dea99"; }
+    { locale = "si"; arch = "linux-x86_64"; sha1 = "edff28fba06cc30ce46f111466dfe344ac2e8dbc"; }
+    { locale = "sk"; arch = "linux-i686"; sha1 = "573e286ecc488a91fa04a8fac775ced4df32bd66"; }
+    { locale = "sk"; arch = "linux-x86_64"; sha1 = "f850204f8921cbf4d576e260ff66ae9200cd61e4"; }
+    { locale = "sl"; arch = "linux-i686"; sha1 = "4d83c7119a6593923bd39fe3339a636573a015b2"; }
+    { locale = "sl"; arch = "linux-x86_64"; sha1 = "b5488e80229ae434af081f64cad2fdc03625a01d"; }
+    { locale = "son"; arch = "linux-i686"; sha1 = "ba787bdcbf1e98625956bf14c7994b3c3a2fc41f"; }
+    { locale = "son"; arch = "linux-x86_64"; sha1 = "e085c04125b4d1d1b293433965debfba728a0382"; }
+    { locale = "sq"; arch = "linux-i686"; sha1 = "a39c46c751b42c7252c3d05551d56e799695f4fa"; }
+    { locale = "sq"; arch = "linux-x86_64"; sha1 = "a50e1fdfe0f1eca9076116f3f475e99cf8cce7cb"; }
+    { locale = "sr"; arch = "linux-i686"; sha1 = "49cc2901574e65eaadb2979d565cd8306295b78d"; }
+    { locale = "sr"; arch = "linux-x86_64"; sha1 = "ba0a9826d086a9b82060de66fa843165117be613"; }
+    { locale = "sv-SE"; arch = "linux-i686"; sha1 = "4d62168c5ee9208dfa02139fcb41d21640d6f35f"; }
+    { locale = "sv-SE"; arch = "linux-x86_64"; sha1 = "b4aa0450c9f3f86cfd5badd4d4de1f01081399c9"; }
+    { locale = "ta"; arch = "linux-i686"; sha1 = "f02c5b2a01d5d7b75ac8f0ae36dd729d0d7618c0"; }
+    { locale = "ta"; arch = "linux-x86_64"; sha1 = "d506d6483032a0673941698d225312747c2972ed"; }
+    { locale = "te"; arch = "linux-i686"; sha1 = "d6b334e90f5c9f25bc579f825e515c4e146ba23d"; }
+    { locale = "te"; arch = "linux-x86_64"; sha1 = "001ff7b638ac20c351346b9e471e148dbbe29238"; }
+    { locale = "th"; arch = "linux-i686"; sha1 = "e2bb54cd40ac2b606880cf86dd8f7d47879c000c"; }
+    { locale = "th"; arch = "linux-x86_64"; sha1 = "498d095091cdf88ecef365f171b42eb3019a5f92"; }
+    { locale = "tr"; arch = "linux-i686"; sha1 = "5f73ef0c54179abdefdfd4ccfe7a9cda30a26f1d"; }
+    { locale = "tr"; arch = "linux-x86_64"; sha1 = "589e80ac2d7f704ab459f1a301455bc330659f84"; }
+    { locale = "uk"; arch = "linux-i686"; sha1 = "dc9a5021ad3c483506e6e66f41879a843dfcbcff"; }
+    { locale = "uk"; arch = "linux-x86_64"; sha1 = "fa3371164881f1117d9d6a9ba2c12a91ebd709fa"; }
+    { locale = "vi"; arch = "linux-i686"; sha1 = "d701f62059e951a9f9470e215fe2842bd0ab3da1"; }
+    { locale = "vi"; arch = "linux-x86_64"; sha1 = "a24cc9fa4ddeead42bdb29a6276af37c03d4c4df"; }
+    { locale = "xh"; arch = "linux-i686"; sha1 = "e0ad059e540bdb3594924a13b2c173d481169f52"; }
+    { locale = "xh"; arch = "linux-x86_64"; sha1 = "d5d20461e179fbd56f32065264137e9f471d1d73"; }
+    { locale = "zh-CN"; arch = "linux-i686"; sha1 = "b6c9d4253009c049f1f10f42fbca8fffd746eeb7"; }
+    { locale = "zh-CN"; arch = "linux-x86_64"; sha1 = "e415a634376c90e4483e41adfc936ad5027b71ed"; }
+    { locale = "zh-TW"; arch = "linux-i686"; sha1 = "4f86ba7995da645717b38c7f15274a1bca05542a"; }
+    { locale = "zh-TW"; arch = "linux-x86_64"; sha1 = "19e6ae725d1aba99a7493839c8eeac95756a2d6a"; }
+    { locale = "zu"; arch = "linux-i686"; sha1 = "9e9a36fafc578a98255951828b08f461eab255e1"; }
+    { locale = "zu"; arch = "linux-x86_64"; sha1 = "7336263c010669d93db4f1662f02a0ece67dd64b"; }
   ];
 }
