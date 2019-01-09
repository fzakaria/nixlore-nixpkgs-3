From: "Michael Francis" <michael@melenion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] update the concourse registry-image resource
Date: Wed, 09 Jan 2019 07:45:26 +0000
Message-ID: <53691.patch.662749297616@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/6627492976169bb04d2c0a2f084173f3f2469b40
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../registry-image-resource/default.nix       |  4 +-
 .../registry-image-resource/deps.nix          | 58 +++++++++----------
 2 files changed, 29 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
index 51eafd6faa37..de931f66b47a 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
@@ -8,7 +8,7 @@
   runCommand,
 }:
 let
-  version = "0.2.0";
+  version = "0.5.0";
   registry-image-resource = buildGoPackage {
     name = "registry-image-resource";
     goPackagePath = "github.com/concourse/registry-image-resource";
@@ -17,7 +17,7 @@ let
       owner = "concourse";
       repo = "registry-image-resource";
       rev = "v${version}";
-      sha256 = "0sz5ig1f1297ma3yi7fc3p4jmn9wm2svnlv2j1l2j5zpv0nqpjx2";
+      sha256 = "1a31gpjdw06qm4fad1mwcnn2hfdpi4na0fc3nn50ydwryc19fyhm";
     };
   };
 
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix
index f1635ad771d5..14237553e5a3 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix
@@ -1,6 +1,14 @@
 # file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
 [
-
+  {
+    goPackagePath = "code.cloudfoundry.org/lager";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/lager";
+      rev = "v2.0.0";
+      sha256 = "05ml0z2931ywl1l1a25wz16in8n7a9hyk29rn4mwmlq2z6r7aas3";
+    };
+  }
   {
     goPackagePath = "github.com/VividCortex/ewma";
     fetch = {
@@ -10,7 +18,15 @@
       sha256 = "14v2dy5gqchjn7k0sd6cx59ms42v681r6xz7cb1kspp4b28a74rw";
     };
   }
-
+  {
+    goPackagePath = "github.com/cenkalti/backoff";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cenkalti/backoff";
+      rev = "v2.1.1";
+      sha256 = "1mf4lsl3rbb8kk42x0mrhzzy4ikqy0jf6nxpzhkr02rdgwh6rjk8";
+    };
+  }
   {
     goPackagePath = "github.com/concourse/go-archive";
     fetch = {
@@ -20,7 +36,15 @@
       sha256 = "14imydlc86sv19jp5v087vz16gpbcvql1g88w40kk299p7rwapp0";
     };
   }
-
+  {
+    goPackagePath = "github.com/concourse/retryhttp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/retryhttp";
+      rev = "7ab5e29e634f";
+      sha256 = "173lpnyarh22gw5d18jimf4nk1glaiibp0ra18kby21ml5j6fn5g";
+    };
+  }
   {
     goPackagePath = "github.com/davecgh/go-spew";
     fetch = {
@@ -30,7 +54,6 @@
       sha256 = "0hka6hmyvp701adzag2g26cxdj47g21x6jz4sc6jjz1mn59d474y";
     };
   }
-
   {
     goPackagePath = "github.com/fatih/color";
     fetch = {
@@ -40,7 +63,6 @@
       sha256 = "0v8msvg38r8d1iiq2i5r4xyfx0invhc941kjrsg5gzwvagv55inv";
     };
   }
-
   {
     goPackagePath = "github.com/fsnotify/fsnotify";
     fetch = {
@@ -50,7 +72,6 @@
       sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
     };
   }
-
   {
     goPackagePath = "github.com/golang/protobuf";
     fetch = {
@@ -60,7 +81,6 @@
       sha256 = "0kf4b59rcbb1cchfny2dm9jyznp8ri2hsb14n8iak1q8986xa0ab";
     };
   }
-
   {
     goPackagePath = "github.com/google/go-cmp";
     fetch = {
@@ -70,7 +90,6 @@
       sha256 = "1fbv0x27k9sn8svafc0hjwsnckk864lv4yi7bvzrxvmd3d5hskds";
     };
   }
-
   {
     goPackagePath = "github.com/google/go-containerregistry";
     fetch = {
@@ -80,7 +99,6 @@
       sha256 = "1l9r4mbpdr23ncfhcpi1f44xrcp5s46j8nhsw9aanhm27mb1nag6";
     };
   }
-
   {
     goPackagePath = "github.com/hpcloud/tail";
     fetch = {
@@ -90,7 +108,6 @@
       sha256 = "1njpzc0pi1acg5zx9y6vj9xi6ksbsc5d387rd6904hy6rh2m6kn0";
     };
   }
-
   {
     goPackagePath = "github.com/konsorten/go-windows-terminal-sequences";
     fetch = {
@@ -100,7 +117,6 @@
       sha256 = "1lchgf27n276vma6iyxa0v1xds68n2g8lih5lavqnx5x6q5pw2ip";
     };
   }
-
   {
     goPackagePath = "github.com/kr/pretty";
     fetch = {
@@ -110,7 +126,6 @@
       sha256 = "18m4pwg2abd0j9cn5v3k2ksk9ig4vlwxmlw9rrglanziv9l967qp";
     };
   }
-
   {
     goPackagePath = "github.com/kr/pty";
     fetch = {
@@ -120,7 +135,6 @@
       sha256 = "0383f0mb9kqjvncqrfpidsf8y6ns5zlrc91c6a74xpyxjwvzl2y6";
     };
   }
-
   {
     goPackagePath = "github.com/kr/text";
     fetch = {
@@ -130,7 +144,6 @@
       sha256 = "1gm5bsl01apvc84bw06hasawyqm4q84vx1pm32wr9jnd7a8vjgj1";
     };
   }
-
   {
     goPackagePath = "github.com/mattn/go-colorable";
     fetch = {
@@ -140,7 +153,6 @@
       sha256 = "1nwjmsppsjicr7anq8na6md7b1z84l9ppnlr045hhxjvbkqwalvx";
     };
   }
-
   {
     goPackagePath = "github.com/mattn/go-isatty";
     fetch = {
@@ -150,7 +162,6 @@
       sha256 = "0zs92j2cqaw9j8qx1sdxpv3ap0rgbs0vrvi72m40mg8aa36gd39w";
     };
   }
-
   {
     goPackagePath = "github.com/onsi/ginkgo";
     fetch = {
@@ -160,7 +171,6 @@
       sha256 = "14wgpdrvpc35rdz3859bz53sc1g4vpr1fysy15wy3ff9gmqs14yg";
     };
   }
-
   {
     goPackagePath = "github.com/onsi/gomega";
     fetch = {
@@ -170,7 +180,6 @@
       sha256 = "1c8rqg5i2hz3snmq7s41yar1zjnzilb0fyiyhkg83v97afcfx79v";
     };
   }
-
   {
     goPackagePath = "github.com/pmezard/go-difflib";
     fetch = {
@@ -180,7 +189,6 @@
       sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
     };
   }
-
   {
     goPackagePath = "github.com/sirupsen/logrus";
     fetch = {
@@ -190,7 +198,6 @@
       sha256 = "0r6334x2bls8ddznvzaldx4g88msjjns4mlks95rqrrg7h0ijigg";
     };
   }
-
   {
     goPackagePath = "github.com/stretchr/objx";
     fetch = {
@@ -200,7 +207,6 @@
       sha256 = "0iph0qmpyqg4kwv8jsx6a56a7hhqq8swrazv40ycxk9rzr0s8yls";
     };
   }
-
   {
     goPackagePath = "github.com/stretchr/testify";
     fetch = {
@@ -210,7 +216,6 @@
       sha256 = "0dlszlshlxbmmfxj5hlwgv3r22x0y1af45gn1vd198nvvs3pnvfs";
     };
   }
-
   {
     goPackagePath = "github.com/vbauerster/mpb";
     fetch = {
@@ -220,7 +225,6 @@
       sha256 = "18m66b80iv9z768c15dqsx5mnjq6iaa6b5lckpdqnynqzkkvw8kk";
     };
   }
-
   {
     goPackagePath = "golang.org/x/crypto";
     fetch = {
@@ -230,7 +234,6 @@
       sha256 = "1iq3w7kykjaan7bblr3jj50vvxl4bs91s5x81gspllkpn40ikx2h";
     };
   }
-
   {
     goPackagePath = "golang.org/x/net";
     fetch = {
@@ -240,7 +243,6 @@
       sha256 = "1fx860zsgzqk28j7lmp96qsfrgb0kzbfjvr294hywswcbwdwkb01";
     };
   }
-
   {
     goPackagePath = "golang.org/x/sync";
     fetch = {
@@ -250,7 +252,6 @@
       sha256 = "0mrjhk7al7yyh76x9flvxy4jm5jyqh2fxbxagpaazxn1xdgkaif3";
     };
   }
-
   {
     goPackagePath = "golang.org/x/sys";
     fetch = {
@@ -260,7 +261,6 @@
       sha256 = "0mslbflrh422mcfg2hs2q1xwm3xwd5prn597w7xqhi3s41mx1vs4";
     };
   }
-
   {
     goPackagePath = "golang.org/x/text";
     fetch = {
@@ -270,7 +270,6 @@
       sha256 = "0r6x6zjzhr8ksqlpiwm5gdd7s209kwk5p4lw54xjvz10cs3qlq19";
     };
   }
-
   {
     goPackagePath = "gopkg.in/check.v1";
     fetch = {
@@ -280,7 +279,6 @@
       sha256 = "0v3bim0j375z81zrpr5qv42knqs0y2qv2vkjiqi5axvb78slki1a";
     };
   }
-
   {
     goPackagePath = "gopkg.in/fsnotify.v1";
     fetch = {
@@ -290,7 +288,6 @@
       sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
     };
   }
-
   {
     goPackagePath = "gopkg.in/tomb.v1";
     fetch = {
@@ -300,7 +297,6 @@
       sha256 = "1lqmq1ag7s4b3gc3ddvr792c5xb5k6sfn0cchr3i2s7f1c231zjv";
     };
   }
-
   {
     goPackagePath = "gopkg.in/yaml.v2";
     fetch = {
