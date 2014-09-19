From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] packer 0.7.0
Date: Fri, 19 Sep 2014 18:32:57 +0000
Message-ID: <4171.patch.dfb31b20bc94@nixpkgs.nixlore.dev>
In-Reply-To: <4171@nixpkgs.nixlore.dev>
References: <4171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4171/commits/dfb31b20bc948fa650ca53fc0487d0feb244283a
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/packer/default.nix |   2 +-
 pkgs/development/tools/packer/deps.nix    | 162 ++++++++--------------
 2 files changed, 57 insertions(+), 107 deletions(-)

diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
index 073de5137f85..2d3d0259ac74 100644
--- a/pkgs/development/tools/packer/default.nix
+++ b/pkgs/development/tools/packer/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, gox, fetchgit, fetchhg, fetchbzr, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "packer-0.6.0";
+  name = "packer-0.7.0";
 
   src = import ./deps.nix {
     inherit stdenv lib fetchgit fetchhg fetchbzr fetchFromGitHub;
diff --git a/pkgs/development/tools/packer/deps.nix b/pkgs/development/tools/packer/deps.nix
index ce56ecad8a28..4ece0c72cc92 100644
--- a/pkgs/development/tools/packer/deps.nix
+++ b/pkgs/development/tools/packer/deps.nix
@@ -7,15 +7,15 @@ let
       src = fetchFromGitHub {
         owner = "mitchellh";
         repo = "packer";
-        rev = "12e28f257f66299e3bb13a053bf06ccd236e7efd";
-        sha256 = "1r5j864kr7lx137c23kk5s82znk11hsrgq98zfz5r8sbzq1xpbzw";
+        rev = "3006be43766b0b538e10d1e355344d7996eeebfb";
+        sha256 = "0lkf2y5znic63b8f8qpgm3gsqhxxafk7aky5m9i8sr83508i5xxv";
       };
     }
     {
       root = "code.google.com/p/go.crypto";
       src = fetchhg {
         url = "http://code.google.com/p/go.crypto";
-        rev = "199";
+        rev = "6e881b5273dfffbadb6a76a61d3c39a71e3588d1";
         sha256 = "0ibrpc6kknzl6a2g2fkxn03mvrd635lcnvf4a9rk1dfrpjbpcixh";
       };
     }
@@ -23,7 +23,7 @@ let
       root = "code.google.com/p/goauth2";
       src = fetchhg {
         url = "http://code.google.com/p/goauth2";
-        rev = "67";
+        rev = "afe77d958c701557ec5dc56f6936fcc194d15520";
         sha256 = "053vajj8hd9869by7z9qfgzn84h6avpcjvyxcyw5jml8dsln4bah";
       };
     }
@@ -31,7 +31,7 @@ let
       root = "code.google.com/p/google-api-go-client";
       src = fetchhg {
         url = "http://code.google.com/p/google-api-go-client";
-        rev = "111";
+        rev = "e1c259484b495133836706f46319f5897f1e9bf6";
         sha256 = "1ib8i1c2mb86lkrr5w7bgwb70gkqmp860wa3h1j8080gxdx3yy16";
       };
     }
@@ -39,7 +39,7 @@ let
       root = "code.google.com/p/gosshold";
       src = fetchhg {
         url = "http://code.google.com/p/gosshold";
-        rev = "2";
+        rev = "9dd3b6b6e7b3e1b7f30c2b58c5ec5fff6bf9feff";
         sha256 = "1ljl8pcxxfz5rv89b2ajd31gxxzifl57kzpksvdhyjdxh98gkvg8";
       };
     }
@@ -48,60 +48,44 @@ let
       src = fetchFromGitHub {
         owner = "ActiveState";
         repo = "tail";
-        rev = "8dcd1ad3e57aa8ce5614a837cbbdb21945fbb55a";
-        sha256 = "1jxj576dd7mawawwg5nzwf6k7sks0r3lp2x8f6kxaps50n3k1wiz";
+        rev = "fd3ba4e64ca930fe21edc4c8a8bd1a075ef7f4ac";
+        sha256 = "0fjaxwxbb74x3nwk5d6ki42b196yp8w661scs6w4pn2s0kkh96a2";
       };
     }
     {
-      root = "github.com/howeyc/fsnotify";
+      root = "github.com/hashicorp/go-checkpoint";
       src = fetchFromGitHub {
-        owner = "howeyc";
-        repo = "fsnotify";
-        rev = "441bbc86b167f3c1f4786afae9931403b99fdacf";
-        sha256 = "1v5vrwhmidxjj6sppinyizf85v60zrmn7i6c9xk0pvx6k0kw2mr2";
-      };
-    }
-    {
-      root = "launchpad.net/tomb";
-      src = fetchbzr {
-        url = "https://launchpad.net/tomb";
-        rev = "17";
-        sha256 = "1cjw0sr9hald1darq6n8akfpkzcgrk3mcq59hga3ibf2lrg35ha0";
+        owner = "hashicorp";
+        repo = "go-checkpoint";
+        rev = "89ef2a697dd8cdb4623097d5bb9acdb19a470767";
+        sha256 = "0mfykh9jkh1m2zxlm2df4j5i6hd6iq1kc8afjladdhcqyrkwcch0";
       };
     }
     {
-      root = "github.com/going/toolkit";
+      root = "github.com/hashicorp/yamux";
       src = fetchFromGitHub {
-        owner = "going";
-        repo = "toolkit";
-        rev = "6185c1893604d52d36a97dd6bb1247ace93a9b80";
-        sha256 = "1kzy5yppalcidsmv5yxmr6lpqplqj07kdqpn77fdp6fbb0y0sg11";
-      };
-    }
-    {
-      root = "code.google.com/p/goprotobuf";
-      src = fetchhg {
-        url = "http://code.google.com/p/goprotobuf";
-        rev = "246";
-        sha256 = "0k4wcv1dnkwcp0gdrajj6kr25f1lg4lgpbi0h5v9l9n7sdwzplf4";
+        owner = "hashicorp";
+        repo = "yamux";
+        rev = "35417c7dfab4085d7c921b33e4d5ea6cf9ceef65";
+        sha256 = "02pk30dgjmp0zz5g3dcll6lf7izmpfh6fw2rp13al7771vaziqyl";
       };
     }
     {
-      root = "github.com/bmizerany/assert";
+      root = "github.com/howeyc/fsnotify";
       src = fetchFromGitHub {
-        owner = "bmizerany";
-        repo = "assert";
-        rev = "e17e99893cb6509f428e1728281c2ad60a6b31e3";
-        sha256 = "1lfrvqqmb09y6pcr76yjv4r84cshkd4s7fpmiy7268kfi2cvqnpc";
+        owner = "howeyc";
+        repo = "fsnotify";
+        rev = "6b1ef893dc11e0447abda6da20a5203481878dda";
+        sha256 = "0s0cs12g7l5xwi555k52jxgz43x7y1pvy9j21qsa2qxxs1d12zv0";
       };
     }
     {
-      root = "github.com/kr/pretty";
+      root = "github.com/going/toolkit";
       src = fetchFromGitHub {
-        owner = "kr";
-        repo = "pretty";
-        rev = "bc9499caa0f45ee5edb2f0209fbd61fbf3d9018f";
-        sha256 = "1m61y592qsnwsqn76v54mm6h2pcvh4wlzbzscc1ag645x0j33vvl";
+        owner = "going";
+        repo = "toolkit";
+        rev = "6185c1893604d52d36a97dd6bb1247ace93a9b80";
+        sha256 = "1kzy5yppalcidsmv5yxmr6lpqplqj07kdqpn77fdp6fbb0y0sg11";
       };
     }
     {
@@ -122,23 +106,6 @@ let
         sha256 = "1l3z3wbb112ar9br44m8g838z0pq2gfxcp5s3ka0xvm1hjvanw2d";
       };
     }
-    {
-      root = "github.com/xiocode/toolkit";
-      src = fetchFromGitHub {
-        owner = "xiocode";
-        repo = "toolkit";
-        rev = "352fd7c6700074a81056cdfc9e82b3e8c5681ac5";
-        sha256 = "0p33zh57xpxyk2wyp9xahdxyrkq48ysihpr0n9kj713q0dh7x4a3";
-      };
-    }
-    {
-      root = "launchpad.net/gocheck";
-      src = fetchbzr {
-        url = "https://launchpad.net/gocheck";
-        rev = "87";
-        sha256 = "1y9fa2mv61if51gpik9isls48idsdz87zkm1p3my7swjdix7fcl0";
-      };
-    }
     {
       root = "github.com/hashicorp/go-version";
       src = fetchFromGitHub {
@@ -171,17 +138,8 @@ let
       src = fetchFromGitHub {
         owner = "mitchellh";
         repo = "goamz";
-        rev = "c3ff5f734c89f1ea1f290c6aadbbceeeb19a623c";
-        sha256 = "1nyi1p5yh21r161icnwkcgmj2y38b4m1jis47vvjbqinrp45w1gq";
-      };
-    }
-    {
-      root = "github.com/motain/gocheck";
-      src = fetchFromGitHub {
-        owner = "motain";
-        repo = "gocheck";
-        rev = "9beb271d26e640863a5bf4a3c5ea40ccdd466b84";
-        sha256 = "07arpwfdb51b5f7kzqnm5s5ndfmxv5j793hpn30nbdcya46diwjd";
+        rev = "6dc85cb578f710cbbb84e7f50eb3cfcc49dbf3ba";
+        sha256 = "1irlzrqv8q146bhy550326jx52ab4f0v8ypm8pbrmcbffpq8g3lb";
       };
     }
     {
@@ -198,8 +156,8 @@ let
       src = fetchFromGitHub {
         owner = "mitchellh";
         repo = "mapstructure";
-        rev = "743fcf103ac7cdbc159e540d9d0e3a7889b87d68";
-        sha256 = "1qqxsnxabd7c04n0ip1wmpr2g913qchqrbmblq0shrf5p1hnszgn";
+        rev = "740c764bc6149d3f1806231418adb9f52c11bcbf";
+        sha256 = "0rlz93rmz465nr0wmzvq1n58yc0qdw7v1chr6zmj9jj9pix0a7cb";
       };
     }
     {
@@ -225,8 +183,8 @@ let
       src = fetchFromGitHub {
         owner = "mitchellh";
         repo = "panicwrap";
-        rev = "1aedff2aaa8b8ff7f65ab58e94ef9f593e2e3bf4";
-        sha256 = "05brbpc7kizzbs1a128fmjddh7rdyg0jzzxgbvrl58cgklh4yzaa";
+        rev = "45cbfd3bae250c7676c077fb275be1a2968e066a";
+        sha256 = "0mbha0nz6zcgp2pny2x03chq1igf9ylpz55xxq8z8g2jl6cxaghn";
       };
     }
     {
@@ -234,8 +192,8 @@ let
       src = fetchFromGitHub {
         owner = "rackspace";
         repo = "gophercloud";
-        rev = "2285a429874c1365ef6c6d3ceb08b1d428e26aca";
-        sha256 = "0py3h64r4wkl2r9j7xlh81nazpg2b0r5ba9iblh6d1380yk4fa7f";
+        rev = "e13cda260ce48d63ce816f4fa72b6c6cd096596d";
+        sha256 = "1bmg9yg36kkqqrnh3dlqkgk6gihfmq48yga9z9y58xnxs2mv1r6v";
       };
     }
     {
@@ -248,47 +206,39 @@ let
       };
     }
     {
-      root = "github.com/ugorji/go";
-      src = fetchFromGitHub {
-        owner = "ugorji";
-        repo = "go";
-        rev = "71c2886f5a673a35f909803f38ece5810165097b";
-        sha256 = "157f24xnkhclrjwwa1b7lmpj112ynlbf7g1cfw0c657iqny5720j";
-      };
-    }
-    {
-      root = "github.com/vmihailenco/msgpack";
+      root = "github.com/tonnerre/golang-pretty";
       src = fetchFromGitHub {
-        owner = "vmihailenco";
-        repo = "msgpack";
-        rev = "20c1b88a6c7fc5432037439f4e8c582e236fb205";
-        sha256 = "1dj5scpfhgnw0yrh0w6jlrb9d03halvsv4l3wgjhazrrimdqf0q0";
+        owner = "tonnerre";
+        repo = "golang-pretty";
+        rev = "e7fccc03e91bad289b96c21aa3312a220689bdd7";
+        sha256 = "1hq36dgd7zpkqqwgx67pw34pig6yihjgzjha278f9x0l85xr9p8n";
       };
     }
     {
-      root = "github.com/ugorji/go-msgpack";
+      root = "github.com/ugorji/go";
       src = fetchFromGitHub {
         owner = "ugorji";
-        repo = "go-msgpack";
-        rev = "75092644046c5e38257395b86ed26c702dc95b92";
-        sha256 = "1bmqi16bfiqw7qhb3d5hbh0dfzhx2bbq1g15nh2pxwxckwh80x98";
+        repo = "go";
+        rev = "e906e395b9d45d3230e800c8ad1f92f99764e753";
+        sha256 = "0dqzbxa4ziw10sa5ksl8sfzm0rhrddp6gs732zs9bjkq4rl50j89";
       };
     }
     {
-      root = "launchpad.net/mgo";
-      src = fetchbzr {
-        url = "https://launchpad.net/mgo";
-        rev = "2";
-        sha256 = "0h1dxzyx5c4r4gfnmjxv92hlhjxrgx9p4g53p4fhmz6x2fdglb0x";
+      root = "github.com/vaughan0/go-ini";
+      src = fetchFromGitHub {
+        owner = "vaughan0";
+        repo = "go-ini";
+        rev = "a98ad7ee00ec53921f08832bc06ecf7fd600e6a1";
+        sha256 = "1l1isi3czis009d9k5awsj4xdxgbxn4n9yqjc1ac7f724x6jacfa";
       };
     }
     {
-      root = "github.com/vmihailenco/bufio";
+      root = "gopkg.in/tomb.v1";
       src = fetchFromGitHub {
-        owner = "vmihailenco";
-        repo = "bufio";
-        rev = "24e7e48f60fc2d9e99e43c07485d9fff42051e66";
-        sha256 = "0x46qnf2f15v7m0j2dcb16raxjamk5rdc7hqwgyxfr1sqmmw3983";
+        owner = "go-tomb";
+        repo = "tomb";
+        rev = "c131134a1947e9afd9cecfe11f4c6dff0732ae58";
+        sha256 = "1pi79071qdlm40m2lab0jis54nc3vwi37wz5rb57jz4gqc7bahn6";
       };
     }
   ];
