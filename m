From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone: init at 1.29
Date: Tue, 31 May 2016 06:48:02 +0000
Message-ID: <15852.patch.0ef2a1597920@nixpkgs.nixlore.dev>
In-Reply-To: <15852@nixpkgs.nixlore.dev>
References: <15852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15852/commits/0ef2a159792052338e762c58ce3643d924615a6d
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 107 +++++++++++++++++++++++++++++----
 1 file changed, 96 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index e95622c053d2..27043c9516ba 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -305,23 +305,16 @@ let
   };
 
   aws-sdk-go = buildFromGitHub {
-    #rev    = "a28ecdc9741b7905b5198059c94aed20868ffc08";
-    rev    = "127313c1b41e534a0456a68b6b3a16712dacb35d";
+    rev    = "d85fa529a99a833067e11c0a838b9db7a5d5ea71";
+    version = "1.1.24";
     owner  = "aws";
     repo   = "aws-sdk-go";
-    #sha256 = "1kgnp5f5c5phmihh8krar9rbkfg0lk73imjhjvkhxirhw04g3n5j";
-    sha256 = "0gd4nzv5jl02qi7g0y8lv6jadk0p52bpbl1r7pfgy8mn1vfxs37m";
+    sha256 = "0lh3z3l551siqwrwvl9ky820ckpsvm8zpnb9p6622cnf6xkq533x";
     goPackageAliases = [
       "github.com/awslabs/aws-sdk-go"
     ];
     buildInputs = [ gucumber testify ];
-    propagatedBuildInputs = [ go-ini ];
-
-    preBuild = ''
-      pushd go/src/$goPackagePath
-      make generate
-      popd
-    '';
+    propagatedBuildInputs = [ ini go-jmespath tools];
   };
 
   azure-sdk-for-go = buildFromGitHub {
@@ -737,6 +730,14 @@ let
     disabled = !isGo14;
   };
 
+  dropbox = buildFromGitHub {
+    rev    = "58f839b21094d5e0af7caf613599830589233d20";
+    owner  = "stacktic";
+    repo   = "dropbox";
+    sha256 = "1psmxpnn40ri9bgjvivljnd4p977f635mh3w7m5mglxxgc9392pi";
+    propagatedBuildInputs = [ oauth2 net ];
+  };
+
   cache = buildFromGitHub {
     rev = "b51b08cb6cf889deda6c941a5205baecfd16f3eb";
     owner = "odeke-em";
@@ -760,6 +761,14 @@ let
     };
   };
 
+  ewma = buildFromGitHub {
+    rev    = "2f8aa9741ab4b5b80945c750b871131b88ef5b7f";
+    version = "1.0";
+    owner  = "VividCortex";
+    repo   = "ewma";
+    sha256 = "0g1pv0zyjkriqmwc8iqv437j0f450sk8g48jycmv78ziwy7wf92h";
+  };
+
   exercism = buildFromGitHub {
     rev = "v2.2.1";
     name = "exercism";
@@ -1123,6 +1132,14 @@ let
     sha256 = "1x7jdcg2r5pakjf20q7bdiidfmv7vcjiyg682186rkp2wz0yws0l";
   };
 
+  goconfig = buildFromGitHub {
+    rev    = "5f601ca6ef4d5cea8d52be2f8b3a420ee4b574a5";
+    version = "20160216";
+    owner  = "Unknwon";
+    repo   = "goconfig";
+    sha256 = "0kgmxvkkb8qa63k6wlm13c6dq203gb3lx1klhswx6cg0nfjp9z9j";
+  };
+
   gocryptfs = buildFromGitHub {
     rev = "v0.5";
     owner = "rfjakob";
@@ -1444,6 +1461,15 @@ let
     dontStrip = true;
   };
 
+  go-acd = buildFromGitHub {
+    rev    = "0bd73ce86fffd8afeafe4e46f419f1a8ce6324b9";
+    version = "20160130";
+    owner  = "ncw";
+    repo   = "go-acd";
+    sha256 = "1vgcglk2pf325hs1319fk73akzi9hd75kwhjq0j4s6l1p7ybj0l7";
+    propagatedBuildInputs = [ go-querystring ];
+  };
+
   go-assert = buildGoPackage rec {
     rev = "e17e99893cb6509f428e1728281c2ad60a6b31e3";
     name = "assert-${stdenv.lib.strings.substring 0 7 rev}";
@@ -1658,6 +1684,14 @@ let
     sha256 = "14ph12krn5zlg00vh9g6g08lkfjxnpw46nzadrfb718yl1hgyk3g";
   };
 
+  go-httpclient = buildFromGitHub {
+    rev    = "63fe23f7434723dc904c901043af07931f293c47";
+    version = "20151014";
+    owner  = "mreiferson";
+    repo   = "go-httpclient";
+    sha256 = "1xp8n4dkvpdphzjj3f547kgpclf5nzci9w09m95bci7pa7nax0hf";
+  };
+
   go-humanize = buildFromGitHub {
     rev = "8929fe90cee4b2cb9deb468b51fb34eba64d1bf0";
     owner = "dustin";
@@ -1697,6 +1731,13 @@ let
     goPackageAliases = [ "github.com/square/go-jose" ];
   };
 
+  go-jmespath = buildFromGitHub {
+    rev    = "0.2.2";
+    owner  = "jmespath";
+    repo   = "go-jmespath";
+    sha256 = "0f4j0m44limnjd6q5fk152g6jq2a5cshcdms4p3a1br8pl9wp5fb";
+  };
+
   go-liblzma = buildFromGitHub {
     rev    = "e74be71c3c60411922b5424e875d7692ea638b78";
     version = "2016-01-01";
@@ -2240,6 +2281,14 @@ let
     subPackages = [ "client" ];
   };
 
+  ini = buildFromGitHub {
+    rev    = "12f418cc7edc5a618a51407b7ac1f1f512139df3";
+    version = "1.11.0";
+    owner  = "go-ini";
+    repo   = "ini";
+    sha256 = "0j13iaag3vjb9p4b6nly1y7rw14akfdkv4mkzbj9sil2s75wsx7p";
+  };
+
   eckardt.influxdb-go = buildGoPackage rec {
     rev = "8b71952efc257237e077c5d0672e936713bad38f";
     name = "influxdb-go-${stdenv.lib.strings.substring 0 7 rev}";
@@ -3448,6 +3497,17 @@ let
     sha256 = "1356a7h8zp1mcywnr0y83w0h4qdblp65rcf9slbx667n8x2rzda8";
   };
 
+  rclone = buildFromGitHub {
+    rev    = "157d7d45f501238ffb891a78b3eaeda81a42861c";
+    version = "1.29";
+    owner  = "ncw";
+    repo   = "rclone";
+    sha256 = "1mwpf6a27c4lcyrrpyas1k17ijs4a6q29048hhh1hg791f781b21";
+
+    buildInputs = [ config pflag open-golang oauth2 aws-sdk-go hashicorp.aws-sdk-go errwrap go-httpclient tb ewma swift
+                    goconfig go-acd google-api-go-client dropbox ];
+  };
+
   redigo = buildFromGitHub {
     rev    = "535138d7bcd717d6531c701ef5933d98b1866257";
     owner  = "garyburd";
@@ -3751,6 +3811,23 @@ let
       text ];
   };
 
+  syncthing-protocol011 = buildFromGitHub {
+    rev = "84365882de255d2204d0eeda8dee288082a27f98";
+    version = "2015-08-28";
+    owner = "syncthing";
+    repo = "protocol";
+    sha256 = "07xjs43lpd51pc339f8x487yhs39riysj3ifbjxsx329kljbflwx";
+    propagatedBuildInputs = [ go-lz4 logger luhn xdr text ];
+  };
+
+  swift = buildFromGitHub {
+    rev    = "aaed45e6d8b38e37e6085a8e5541a11496f160bd";
+    version = "20160216";
+    owner  = "ncw";
+    repo   = "swift";
+    sha256 = "1sh4lnqh934g4jws3g7vh0w7n882jwybc95jgnnpyk8k1zmifbv2";
+  };
+
   tablewriter = buildFromGitHub {
     rev    = "cca8bbc0798408af109aaaa239cbd2634846b340";
     version = "2016-01-15";
@@ -3760,6 +3837,14 @@ let
     propagatedBuildInputs = [ mattn.go-runewidth ];
   };
 
+  tb = buildFromGitHub {
+    rev    = "19f4c3d79d2bd67d0911b2e310b999eeea4454c1";
+    version = "20151208";
+    owner  = "tsenart";
+    repo   = "tb";
+    sha256 = "148vy4xij5qm8dq5plyczx2wbpi4gpg8ksr5r3b4m8j0z1kjws8y";
+  };
+
   termbox-go = buildGoPackage rec {
     rev = "9aecf65084a5754f12d27508fa2e6ed56851953b";
     name = "termbox-go-${stdenv.lib.strings.substring 0 7 rev}";
