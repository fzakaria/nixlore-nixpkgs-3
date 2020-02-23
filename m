From: "Greg Roodt" <greg@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo: 2.4.3 -> 2.5.1
Date: Sun, 23 Feb 2020 06:31:09 +0000
Message-ID: <80870.patch.0ee6830169c0@nixpkgs.nixlore.dev>
In-Reply-To: <80870@nixpkgs.nixlore.dev>
References: <80870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80870/commits/0ee6830169c0ab59968b5d7de1e2a0683ef66578
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/argo/default.nix       |   4 +-
 .../networking/cluster/argo/deps.nix          | 370 ++++++++++++++----
 2 files changed, 286 insertions(+), 88 deletions(-)

diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
index 9295e90794d2..367cd4b55479 100644
--- a/pkgs/applications/networking/cluster/argo/default.nix
+++ b/pkgs/applications/networking/cluster/argo/default.nix
@@ -2,13 +2,13 @@
 
 buildGoPackage rec {
   pname = "argo";
-  version = "2.4.3";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo";
     rev = "v${version}";
-    sha256 = "15726n5rrbzszq5dpmrxbw9cn7ahihn28jqk274270140gz5aak1";
+    sha256 = "0q8pvzinpp5ffnl671h38m2i26cyqkpxnhs2kcccvidh3200zia3";
   };
 
   goDeps = ./deps.nix;
diff --git a/pkgs/applications/networking/cluster/argo/deps.nix b/pkgs/applications/networking/cluster/argo/deps.nix
index b275cd21cf48..e0b78eb60acf 100644
--- a/pkgs/applications/networking/cluster/argo/deps.nix
+++ b/pkgs/applications/networking/cluster/argo/deps.nix
@@ -5,8 +5,8 @@
     fetch = {
       type = "git";
       url = "https://code.googlesource.com/gocloud";
-      rev =  "ceeb313ad77b789a7fa5287b36a1d127b69b7093";
-      sha256 = "0z5z3qag9g4fc7g6di7ijxzz0s3c7al1rx0sxxkbqbpwlgk4iwf2";
+      rev =  "b4cdc8d6eb508c4e74df26094d1adb678c87f818";
+      sha256 = "02iixs99j192i9gmslpmvwi63sznxv2a3wrcnpgd7rksban323sm";
     };
   }
   {
@@ -54,13 +54,22 @@
       sha256 = "0n0srpqwbaan1wrhh2b7ysz543pjs1xw2rghvqyffg9l0g8kzgcw";
     };
   }
+  {
+    goPackagePath  = "github.com/ajg/form";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ajg/form";
+      rev =  "5c4e22684113ffc2a77577c178189940925f9aef";
+      sha256 = "1d6sxzzf9yycdf8jm5877y0khmhkmhxfw3sc4xpdcsrdlc7gqh5a";
+    };
+  }
   {
     goPackagePath  = "github.com/argoproj/pkg";
     fetch = {
       type = "git";
       url = "https://github.com/argoproj/pkg";
-      rev =  "5616f48963eebf7cca912632230032b263bb62bc";
-      sha256 = "1m50mpmgdv4hjdpl994xdkdbjfwv7dagn6mhix17cb5mf61ixs6z";
+      rev =  "2dd1f3f6b4deca27909682ef521086e5c721f522";
+      sha256 = "00p5igxx5mcwr75mvs16wxiagw7v0va2pihy7q0wlz2pq6wji397";
     };
   }
   {
@@ -68,8 +77,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/aws/aws-sdk-go";
-      rev =  "d57c8d96f72d9475194ccf18d2ba70ac294b0cb3";
-      sha256 = "09bv2ay7vnv15vj83ysqs98v0hcjg0nziwnp7qjdr0iasrhl4r21";
+      rev =  "37d4ae75714c4c838ccef5fcdb08df80f37bfffa";
+      sha256 = "1i2ghf1dlyvh95z767zip79jkwrvqic1833djglbgjk0bblp61zh";
     };
   }
   {
@@ -140,8 +149,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/emicklei/go-restful";
-      rev =  "6ac3b8eb89d325e5c750d77f344a6870464d03c3";
-      sha256 = "0dgjld5240xhz45rj929ffm452n931qfw3fx8x99vhlnii9qrwz2";
+      rev =  "99f05a26a0a1c71e664ebe6a76d29b2c80333056";
+      sha256 = "197ddhxhhgjj6xi2zlldrmvikwiplna1qr2svlqzsrmsq6w97md1";
     };
   }
   {
@@ -158,8 +167,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/evanphx/json-patch";
-      rev =  "026c730a0dcc5d11f93f1cf1cc65b01247ea7b6f";
-      sha256 = "144mk2v9q37l1qjf8498nff4hhz96mlkl7ls7ihixbmrji4lmch4";
+      rev =  "bf22ed9311622d93e213ba31e4ae7a5771e5d379";
+      sha256 = "1qry2vdabjgcrmzzrylfj1bfsvpmhj774fcr6ydzlkf0kn6ls04h";
+    };
+  }
+  {
+    goPackagePath  = "github.com/fatih/structs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/structs";
+      rev =  "4966fc68f5b7593aafa6cbbba2d65ec6e1416047";
+      sha256 = "1wrhb8wp8zpzggl61lapb627lw8yv281abvr6vqakmf569nswa9q";
     };
   }
   {
@@ -176,8 +194,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-openapi/jsonpointer";
-      rev =  "a105a905c5e6ad147f08504784917f3e178e0ba5";
-      sha256 = "1s3cqf4svrbygvvpvi7hf122szsgihas52vqh0bba3avf4w03g9n";
+      rev =  "ed123515f087412cd7ef02e49b0b0a5e6a79a360";
+      sha256 = "1m4bb7c5y8ss2s8wl50k7lsk84nl4lcldkbkphrfdl21y51gz4jr";
     };
   }
   {
@@ -185,8 +203,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-openapi/jsonreference";
-      rev =  "2903bfd4bfbaf188694f1edf731f2725a8fa344f";
-      sha256 = "0v933yvcwyzzlpdxwb9204ki7lls2rwfd96ww2i901ndvz37kdf8";
+      rev =  "82f31475a8f7a12bc26962f6e26ceade8ea6f66a";
+      sha256 = "1ln21xai74fynwmi4ck5j0c70yszjy96wfagc705y8khjxsgncsw";
     };
   }
   {
@@ -194,8 +212,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-openapi/spec";
-      rev =  "bdfd7e07daecc404d77868a88b2364d0aed0ee5a";
-      sha256 = "1r2my46qc85fp1j4lbddmd6c1n0am9bq1wyqsnw7x8raiznqxp5l";
+      rev =  "772572fd19ebcc983369e53bfaed4bde2077fe0c";
+      sha256 = "0pk41di17ckrvacgr9z5sgsd24hm2cxl15irvsd1c3ivjqzzrs34";
     };
   }
   {
@@ -203,8 +221,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-openapi/swag";
-      rev =  "c3d0f7896d589f3babb99eea24bbc7de98108e72";
-      sha256 = "1z34vqc5yz6rzvarrvlhkimxx33p74iaxb28l1mv716njvlsmjhg";
+      rev =  "8a84ec635f1b280a7062edeab609f0667a053248";
+      sha256 = "1k5gbwschfaybj3p4zdsrbf8ax4s1vzwd1w8s3x2wbr8mwixfiwb";
     };
   }
   {
@@ -221,8 +239,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/gogo/protobuf";
-      rev =  "0ca988a254f991240804bf9821f3450d87ccbb1b";
-      sha256 = "0slfyrmbpdcppf0z3waar90bpszdhi2gv705ys1b0zx5x6ax8f1a";
+      rev =  "5628607bb4c51c3157aacc3a50f0ab707582b805";
+      sha256 = "0x77x64sxjgfhmbijqfzmj8h4ar25l2w97h01q3cqs1wk7zfnkhp";
+    };
+  }
+  {
+    goPackagePath  = "github.com/golang/glog";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/glog";
+      rev =  "23def4e6c14b4da8ac2ed8007337bc5eb5007998";
+      sha256 = "0jb2834rw5sykfr937fxi8hxi2zy80sj2bdn9b3jb4b26ksqng30";
     };
   }
   {
@@ -234,6 +261,24 @@
       sha256 = "1k1wb4zr0qbwgpvz9q5ws9zhlal8hq7dmq62pwxxriksayl6hzym";
     };
   }
+  {
+    goPackagePath  = "github.com/google/go-cmp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-cmp";
+      rev =  "2d0692c2e9617365a95b295612ac0d4415ba4627";
+      sha256 = "1caw49i0plkjxir7kdf5qhwls3krqwfmi7g4h392rdfwi3kfahx1";
+    };
+  }
+  {
+    goPackagePath  = "github.com/google/go-querystring";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-querystring";
+      rev =  "44c6ddd0a2342c386950e880b658017258da92fc";
+      sha256 = "0xl12bqyvmn4xcnf8p9ksj9rmnr7s40pvppsdmy8n9bzw1db0iwz";
+    };
+  }
   {
     goPackagePath  = "github.com/google/gofuzz";
     fetch = {
@@ -252,6 +297,15 @@
       sha256 = "1f4bs71hrqkwg8fdhsxh25s12xnkxly13cnmp6m4qj6vc6k6zr2n";
     };
   }
+  {
+    goPackagePath  = "github.com/gophercloud/gophercloud";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gophercloud/gophercloud";
+      rev =  "c99da270f3181ddc1b3d5c5e7d040971024cb71a";
+      sha256 = "0mx0814n0dlcpg5gjkri07yy3ps3563i5vh4zhjyx2fh42i9kgyr";
+    };
+  }
   {
     goPackagePath  = "github.com/gorilla/websocket";
     fetch = {
@@ -261,13 +315,22 @@
       sha256 = "03n1n0nwz3k9qshmriycqznnnvd3dkzsfwpnfjzzvafjxk9kyapv";
     };
   }
+  {
+    goPackagePath  = "github.com/grpc-ecosystem/go-grpc-middleware";
+    fetch = {
+      type = "git";
+      url = "https://github.com/grpc-ecosystem/go-grpc-middleware";
+      rev =  "dd15ed025b6054e5253963e355991f3070d4e593";
+      sha256 = "1rb36x3wax6adkb0i7sn53jjyqb63lam4w5qhbs495zlyhcalmrc";
+    };
+  }
   {
     goPackagePath  = "github.com/grpc-ecosystem/grpc-gateway";
     fetch = {
       type = "git";
       url = "https://github.com/grpc-ecosystem/grpc-gateway";
-      rev =  "471f45a5a99a578de7a8638dc7ed29e245bde097";
-      sha256 = "1jbr14p1dh6jpq3q6b4nq97ryh56h17ali0nckicpxhdrvxgi81c";
+      rev =  "f7120437bb4f6c71f7f5076ad65a45310de2c009";
+      sha256 = "0rmg5p3vjrdhjc963anq6q5h9mw0fgckiw8nd6gc8ggxm983jr0d";
     };
   }
   {
@@ -293,8 +356,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/imdario/mergo";
-      rev =  "7c29201646fa3de8506f701213473dd407f19646";
-      sha256 = "05ir0jj74w0yfi1lrhjd97v759in1dpsma64cgmbiqvyp6hfmmf8";
+      rev =  "1afb36080aec31e0d1528973ebe6721b191b0369";
+      sha256 = "15xwyrnwng11ib0fxi7clwick2r0njwn0gs3va2g5m1ad418ry57";
+    };
+  }
+  {
+    goPackagePath  = "github.com/imkira/go-interpol";
+    fetch = {
+      type = "git";
+      url = "https://github.com/imkira/go-interpol";
+      rev =  "5accad8134979a6ac504d456a6c7f1c53da237ca";
+      sha256 = "180h3pf2p0pch6hmqf45wk7wd87md83d3p122f8ll43x5nja5mph";
     };
   }
   {
@@ -338,8 +410,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/json-iterator/go";
-      rev =  "27518f6661eba504be5a7a9a9f6d9460d892ade3";
-      sha256 = "0n79p4s67zl5zprxv7diayw3vavnmmfqkmd6snz0i9bxp825dsyz";
+      rev =  "acfec88f7a0d5140ace3dcdbee10184e3684a9e1";
+      sha256 = "0pkn2maymgl9v6vmq9q1si8xr5bbl88n6981y0lx09px6qxb29qx";
     };
   }
   {
@@ -351,6 +423,15 @@
       sha256 = "05jvz5r58a057zxvic9dyr9v2wilha8l6366npwkqgxmnmk9sh5f";
     };
   }
+  {
+    goPackagePath  = "github.com/klauspost/compress";
+    fetch = {
+      type = "git";
+      url = "https://github.com/klauspost/compress";
+      rev =  "f61bac3a179b270c811148ce2a1f819dfc82825f";
+      sha256 = "1zxsma7gm80a2wga906djpylnl3jzcgjgk4kcs76i55v4kplfypk";
+    };
+  }
   {
     goPackagePath  = "github.com/konsorten/go-windows-terminal-sequences";
     fetch = {
@@ -365,8 +446,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/lib/pq";
-      rev =  "3427c32cb71afc948325f299f040e53c1dd78979";
-      sha256 = "08j1smm6rassdssdks4yh9aspa1dv1g5nvwimmknspvhx8a7waqz";
+      rev =  "99274577be97ac9b1d95a2d61d566dc9b7cc6a54";
+      sha256 = "0bfravwqyj7z6v4lhsibbmgp7lajdydy4ij6c81g8hv0067x2mqw";
     };
   }
   {
@@ -374,8 +455,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/mailru/easyjson";
-      rev =  "b2ccc519800e761ac8000b95e5d57c80a897ff9e";
-      sha256 = "0q85h383mhbkcjm2vqm72bi8n2252fv3c56q3lclzb8n2crnjcdk";
+      rev =  "1b2b06f5f209fea48ff5922d8bfb2b9ed5d8f00b";
+      sha256 = "13zv5fvjp3nr65lhqhiw6i6mlmqvyls882rlmcas0ab35alsxni8";
     };
   }
   {
@@ -464,8 +545,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/client_model";
-      rev =  "14fe0d1b01d4d5fc031dd4bec1823bd3ebbe8016";
-      sha256 = "0zdmk6rbbx39cvfz0r59v2jg5sg9yd02b4pds5n5llgvivi99550";
+      rev =  "d1d2010b5beead3fa1c5f271a5cf626e40b3ad6e";
+      sha256 = "1hcqnx9szzk3rs49nbzlynskll01l94vamwcly5yvjdfk0lkm9ml";
     };
   }
   {
@@ -473,8 +554,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/common";
-      rev =  "31bed53e4047fd6c510e43a941f90cb31be0972a";
-      sha256 = "1q16br348117ffycxdwsldb0i39p34miclfa8z93k6vjwnrqbh2l";
+      rev =  "287d3e634a1e550c9e463dd7e5a75a422c614505";
+      sha256 = "0a8yc0ppp50479sdhg9zbjnc4p7sqs6pdzvp27wzvccagbcy310c";
     };
   }
   {
@@ -482,8 +563,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/prometheus/procfs";
-      rev =  "00ec24a6a2d86e7074629c8384715dbb05adccd8";
-      sha256 = "1z5jq5rjala0a0di4nwk1rai0z9f73qwqj6mgcbpjbg2qknlb544";
+      rev =  "6d489fc7f1d9cd890a250f3ea3431b1744b9623f";
+      sha256 = "076wblhz8fjdc73fmz1lg0hafbwg1xv8hszm78lbg9anjpfgacvq";
+    };
+  }
+  {
+    goPackagePath  = "github.com/robfig/cron";
+    fetch = {
+      type = "git";
+      url = "https://github.com/robfig/cron";
+      rev =  "ccba498c397bb90a9c84945bbb0f7af2d72b6309";
+      sha256 = "1agzbw2dfk2d1mpmddr85s5vh6ygm8kqrvfg87i9d2wqnlsnliqm";
     };
   }
   {
@@ -491,8 +581,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/sergi/go-diff";
-      rev =  "1744e2970ca51c86172c8190fadad617561ed6e7";
-      sha256 = "0swiazj8wphs2zmk1qgq75xza6m19snif94h2m6fi8dqkwqdl7c7";
+      rev =  "58c5cb1602ee9676b5d3590d782bedde80706fcc";
+      sha256 = "0ir8ali2vx0j7pipmlfd6k8c973akyy2nmbjrf008fm800zcp7z2";
     };
   }
   {
@@ -504,6 +594,24 @@
       sha256 = "087k2lxrr9p9dh68yw71d05h5g9p5v26zbwd6j7lghinjfaw334x";
     };
   }
+  {
+    goPackagePath  = "github.com/skratchdot/open-golang";
+    fetch = {
+      type = "git";
+      url = "https://github.com/skratchdot/open-golang";
+      rev =  "eef8423979666925a58eb77f9db583e54320d5a4";
+      sha256 = "0n6387csjn024db8wldadsiy8ljz7lk7szl6ls28fcbkax7rw86y";
+    };
+  }
+  {
+    goPackagePath  = "github.com/soheilhy/cmux";
+    fetch = {
+      type = "git";
+      url = "https://github.com/soheilhy/cmux";
+      rev =  "e09e9389d85d8492d313d73d1469c029e710623f";
+      sha256 = "1f736g68d9vwlyfb6g0fxkr0r875369xafk30cz8kaq5niaqwv0h";
+    };
+  }
   {
     goPackagePath  = "github.com/spf13/cobra";
     fetch = {
@@ -518,8 +626,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/spf13/pflag";
-      rev =  "298182f68c66c05229eb03ac171abe6e309ee79a";
-      sha256 = "1cj3cjm7d3zk0mf1xdybh0jywkbbw7a6yr3y22x9sis31scprswd";
+      rev =  "2e9d26c8c37aae03e3f9d4e90b7116f5accb7cab";
+      sha256 = "0gpmacngd0gpslnbkzi263f5ishigzgh6pbdv9hp092rnjl4nd31";
     };
   }
   {
@@ -554,8 +662,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/tidwall/gjson";
-      rev =  "c5e72cdf74dff23857243dd662c465b810891c21";
-      sha256 = "0cg23va26ga6d0gckp5i3ramc98cbz6ij9gn9dqqyc8igvcx9cb3";
+      rev =  "5c2e4b382486589dad7478130a364ee2fa6a068b";
+      sha256 = "1274w0ii0mkm4myh196li2cs9b961pf1pi4jkjqc20hm2kia0nnv";
     };
   }
   {
@@ -585,13 +693,22 @@
       sha256 = "01lqzjddq6kz9v41nkky7wbgk7f1cw036sa7ldz10d82g5klzl93";
     };
   }
+  {
+    goPackagePath  = "github.com/valyala/fasthttp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/valyala/fasthttp";
+      rev =  "e5f51c11919d4f66400334047b897ef0a94c6f3c";
+      sha256 = "0g24gys7xk449jd9ja89vr33i3amcb12jnmhsrmd5r2q8byv3l09";
+    };
+  }
   {
     goPackagePath  = "github.com/valyala/fasttemplate";
     fetch = {
       type = "git";
       url = "https://github.com/valyala/fasttemplate";
-      rev =  "8b5e4e491ab636663841c42ea3c5a9adebabaf36";
-      sha256 = "0l131znbv8v67y20s4q361mwiww2c33zdc68mwvxchzk1gpy5ywq";
+      rev =  "8fcc7a99b5795b7c3e95172237cf93282fc339a9";
+      sha256 = "089wm839lqmw9knr3ifbi82iykaybk0zxzp3c02lsh31wax4f8a2";
     };
   }
   {
@@ -603,6 +720,60 @@
       sha256 = "1chjlnv5d6svpymxgsr62d992m2xi6jb5lybjc5zn1h3hv1m01av";
     };
   }
+  {
+    goPackagePath  = "github.com/xeipuuv/gojsonpointer";
+    fetch = {
+      type = "git";
+      url = "https://github.com/xeipuuv/gojsonpointer";
+      rev =  "02993c407bfbf5f6dae44c4f4b1cf6a39b5fc5bb";
+      sha256 = "0y7gmpgsm8c12ax4a0ij9srmd9d424iq224n172ckwfqf37amvzy";
+    };
+  }
+  {
+    goPackagePath  = "github.com/xeipuuv/gojsonreference";
+    fetch = {
+      type = "git";
+      url = "https://github.com/xeipuuv/gojsonreference";
+      rev =  "bd5ef7bd5415a7ac448318e64f11a24cd21e594b";
+      sha256 = "1xby79padc7bmyb8rfbad8wfnfdzpnh51b1n8c0kibch0kwc1db5";
+    };
+  }
+  {
+    goPackagePath  = "github.com/xeipuuv/gojsonschema";
+    fetch = {
+      type = "git";
+      url = "https://github.com/xeipuuv/gojsonschema";
+      rev =  "82fcdeb203eb6ab2a67d0a623d9c19e5e5a64927";
+      sha256 = "1mqiq0r8qw4qlfp3ls8073r6514rmzwrmdn4j33rppk3zh942i6l";
+    };
+  }
+  {
+    goPackagePath  = "github.com/yalp/jsonpath";
+    fetch = {
+      type = "git";
+      url = "https://github.com/yalp/jsonpath";
+      rev =  "5cc68e5049a040829faef3a44c00ec4332f6dec7";
+      sha256 = "0kkyxp1cg3kfxy5hhwzxg132jin4xb492z5jpqq94ix15v6rdf4b";
+    };
+  }
+  {
+    goPackagePath  = "github.com/yudai/gojsondiff";
+    fetch = {
+      type = "git";
+      url = "https://github.com/yudai/gojsondiff";
+      rev =  "7b1b7adf999dab73a6eb02669c3d82dbb27a3dd6";
+      sha256 = "1nxnnrglpwm30jm956pf82dgvnzpbq79rb0k53408ip5wchrdcdp";
+    };
+  }
+  {
+    goPackagePath  = "github.com/yudai/golcs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/yudai/golcs";
+      rev =  "ecda9a501e8220fae3b4b600c3db4b0ba22cfc68";
+      sha256 = "0mx6wc5fz05yhvg03vvps93bc5mw4vnng98fhmixd47385qb29pq";
+    };
+  }
   {
     goPackagePath  = "go.opencensus.io";
     fetch = {
@@ -617,8 +788,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/crypto";
-      rev =  "9756ffdc24725223350eb3266ffb92590d28f278";
-      sha256 = "0q7hxaaq6lp0v8qqzifvysl47z5rfdlrxkh3d29vsl3wyby3dxl8";
+      rev =  "53104e6ec876ad4e22ad27cce588b01392043c1b";
+      sha256 = "0gsgkvgvlp0hc9v1cx8mlvffzpwm6vv986laknjqhv9rayxbqf4a";
     };
   }
   {
@@ -626,8 +797,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/net";
-      rev =  "ba9fcec4b297b415637633c5a6e8fa592e4a16c3";
-      sha256 = "1hbqvy6r0s5h0dpdqw8fynl3cq0acin3iyqki9xvl5r8h33yb9bx";
+      rev =  "c0dbc17a35534bf2e581d7a942408dc936316da4";
+      sha256 = "1f1xqh2cvr629fkg9n9k347vf6g91jkrsmgmy8hlqdrq163blb54";
     };
   }
   {
@@ -635,8 +806,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/oauth2";
-      rev =  "0f29369cfe4552d0e4bcddc57cc75f4d7e672a33";
-      sha256 = "06jwpvx0x2gjn2y959drbcir5kd7vg87k0r1216abk6rrdzzrzi2";
+      rev =  "eca82077e2d19b991e5e0f0011c8e609870abb19";
+      sha256 = "04fxa7idng5685220lygahclc3cjbb6a7n1sidrsfjqxhj8q837l";
     };
   }
   {
@@ -644,8 +815,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sync";
-      rev =  "112230192c580c3556b8cee6403af37a4fc5f28c";
-      sha256 = "05i2k43j2d0llq768hg5pf3hb2yhfzp9la1w5wp0rsnnzblr0lfn";
+      rev =  "cd5d95a43a6e21273425c7ae415d3df9ea832eeb";
+      sha256 = "1nqkyz2y1qvqcma52ijh02s8aiqmkfb95j08f6zcjhbga3ds6hds";
     };
   }
   {
@@ -653,8 +824,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sys";
-      rev =  "9109b7679e13aa34a54834cfb4949cac4b96e576";
-      sha256 = "169sg6fyjkykiylrgxr0pynv2zc3frkgssbsk5w2lqyl8mb319hl";
+      rev =  "548cf772de5052aa878ccb47cdeb7d262b75c8ec";
+      sha256 = "1r8mbj5v58hx6090nq2hrngxzdd3a1vjpzy7mbh28rzpbpl16klj";
     };
   }
   {
@@ -671,8 +842,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/time";
-      rev =  "9d24e82272b4f38b78bc8cff74fa936d31ccd8ef";
-      sha256 = "1f5nkr4vys2vbd8wrwyiq2f5wcaahhpxmia85d1gshcbqjqf8dkb";
+      rev =  "555d28b269f0569763d25dbe1a237ae74c6bcc82";
+      sha256 = "1rhl4lyz030kwfsg63yk83yd3ivryv1afmzdz9sxbhcj84ym6h4r";
     };
   }
   {
@@ -680,8 +851,17 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/tools";
-      rev =  "be0da057c5e3c2df569a2c25cd280149b7d7e7d0";
-      sha256 = "19i9sjvbk79sgzyzjzrnmf575rnwj2bjsj4r1fmp7827dq97kqks";
+      rev =  "53017a39ae3660ac73c3a5aa30e4af6fd0ed8b6c";
+      sha256 = "1vnx3cby247h5ychy5nrym2nrg8i1748n6lyb84iizrpia5ldpc5";
+    };
+  }
+  {
+    goPackagePath  = "gonum.org/v1/gonum";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gonum/gonum";
+      rev =  "402b1e2868774b0eee0ec7c85bb9a7b36cf650ae";
+      sha256 = "0sjbq6v8hhagqgcjchbc4ph42jybhxb9c4ndn7b8h2iq20cbrlq1";
     };
   }
   {
@@ -689,8 +869,8 @@
     fetch = {
       type = "git";
       url = "https://code.googlesource.com/google-api-go-client";
-      rev =  "feb0267beb8644f5088a03be4d5ec3f8c7020152";
-      sha256 = "1lzdzkd2i41v6amxs9jah1q44qbvf1yvm8906jpfjiq6c3ffhqss";
+      rev =  "aa5d4e47691e7ae1aebb5221ff8e4beea23fad72";
+      sha256 = "1ljhwv5xsgsbqia70f35q19vwrsm47sh08ljbwdyfa867ff17qdh";
     };
   }
   {
@@ -698,8 +878,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/golang/appengine";
-      rev =  "5f2a59506353b8d5ba8cbbcd9f3c1f41f1eaf079";
-      sha256 = "1gwcwh8w5b1l15pjm8pqs3bbymvjcak3wva37zi5z9ilzr8c5wnx";
+      rev =  "971852bfffca25b069c31162ae8f247a3dba083b";
+      sha256 = "05hbq4cs7bqw0zl17bx8rzdkszid3nyl92100scg3jjrg70dhm7w";
     };
   }
   {
@@ -707,8 +887,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/google/go-genproto";
-      rev =  "24fa4b261c55da65468f2abfdae2b024eef27dfb";
-      sha256 = "109zhaqlfd8zkbr1hk6zqbs6vcxfrk64scjwh2nswph05gr0m84d";
+      rev =  "f3c370f40bfba3cb25c5c2f823a1a8031b5ad724";
+      sha256 = "1affmvffsdh1cigam7iykzhbc8z23xgr230ybwsd2fzkanf6f5nc";
     };
   }
   {
@@ -716,8 +896,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/grpc/grpc-go";
-      rev =  "6eaf6f47437a6b4e2153a190160ef39a92c7eceb";
-      sha256 = "1cn33r2gclmq2v1ndpf1n5bmhf2qs8mms7ii5cnl6f9ch4r2c4k3";
+      rev =  "f5b0812e6fe574d90da76b205e9eb51f6ddb1919";
+      sha256 = "1qsb2mcswpp3vd7i9gfvz4a3ypdwk2svhhn09nyywgb1vvw80krv";
+    };
+  }
+  {
+    goPackagePath  = "gopkg.in/gavv/httpexpect.v2";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gavv/httpexpect";
+      rev =  "f1807e85af0b542c4f114936650092eb0ac1bf6a";
+      sha256 = "1dgmgzfj4iqighp6vs0hapr7fyypr2q3hnzymb1bx1y7qglgr0mr";
     };
   }
   {
@@ -734,8 +923,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-ini/ini";
-      rev =  "d4cae42d398bc0095297fc3315669590d29166ea";
-      sha256 = "1z7531wz62305hwg9y2f04d819am8x3ys96ssy6qndlzmw60yjsr";
+      rev =  "94291fffe2b14f4632ec0e67c1bfecfc1287a168";
+      sha256 = "08rjm2vzglr6afliprjsdaa2i7dwx0dlgkpp2z8ca6ynszi14v8g";
     };
   }
   {
@@ -806,8 +995,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-yaml/yaml";
-      rev =  "51d6538a90f86fe93ac480b35f37b2be17fef232";
-      sha256 = "01wj12jzsdqlnidpyjssmj0r4yavlqy7dwrg7adqd8dicjc4ncsa";
+      rev =  "1f64d6156d11335c3f22d9330b0ad14fc1e789ce";
+      sha256 = "0k5xcwkd3wmcx54isk7ck9cwp8fapfhyqdz3f13kxp77cxqizazj";
     };
   }
   {
@@ -815,8 +1004,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/api";
-      rev =  "e3a6b8045b0b303430f6d0c261fd9e35be50800e";
-      sha256 = "1c1nrcy0j7aj93l2xgdw0asyvxa4h8pzz004drf7pvh9pvsg0vqq";
+      rev =  "17cfeff5d095b34109abafab4985d9e3dfee89cd";
+      sha256 = "0hbxxry3dx48brvrrh7gaqgir4nsjgysq2x6vk9r7hhyqsfzy5wf";
     };
   }
   {
@@ -824,8 +1013,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/apimachinery";
-      rev =  "8f6ac2502e5143406f4eaedc4ca4262854d877ce";
-      sha256 = "0v8cb63nvry4b0ls1h185hb3llp6rk0b4n92f76jcjsv1b7sspbi";
+      rev =  "f69eda767ee8601f65e8966e702f25a344dd2698";
+      sha256 = "1jb9lyg7bbif792ma5nlv89437gfmy9v14lfb37h51wwgy214m7f";
     };
   }
   {
@@ -833,8 +1022,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/client-go";
-      rev =  "6d55c1b1f1ca8ad83d572bbc3ca55ba5526d9d71";
-      sha256 = "1j8m0pqn9c6lwr7h5aq7zrpdd73bwbwnhy4mbc0654ylmc3lnq8q";
+      rev =  "73fd2ddc918095ed6a4da2073b2f79e7721cf44b";
+      sha256 = "1drccl46d1l85m1mlgd4w8f5qw5w0cgs1jhqw0j2ywc7bpkqrgn0";
     };
   }
   {
@@ -842,8 +1031,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/code-generator";
-      rev =  "6c2a4329ac290d921e8616cad41635c87dbb1518";
-      sha256 = "18kx2wcqb5cvivbl61q7vyic5rp0fica9n6xgrjfsxczjbihlq70";
+      rev =  "f86ae06843c69c152fba512e9c2f547e3b7df88c";
+      sha256 = "0p6qysqpmfnmqz4ky268hrp04ikm0an4sxx81v9pp9ym0kkg6imc";
     };
   }
   {
@@ -851,8 +1040,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/gengo";
-      rev =  "a874a240740c2ae854082ec73d46c5efcedd2149";
-      sha256 = "0z8gay4bj6l8cv7gzi55l2c3jx94caq28sk0x6p3s6wxqxmnqp92";
+      rev =  "d8ecbaa43afd0cfa7a3370d5642b814840456eca";
+      sha256 = "0byr25yv8x3wynrx6dgm1a2nsb58r8l08mxblzlhk47ddwgnvfm0";
     };
   }
   {
@@ -860,8 +1049,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/klog";
-      rev =  "3ca30a56d8a775276f9cdae009ba326fdc05af7f";
-      sha256 = "0a7kn145q4cbsd2cfpv7sz09prjrxl6aaqzdcgq7p7jxc23a7zps";
+      rev =  "2ca9ad30301bf30a8a6e0fa2110db6b8df699a91";
+      sha256 = "1cgannfmldcrcksb2wqdn2b5qabqyxl9r25w9y4qbljw24hhnlvn";
     };
   }
   {
@@ -869,8 +1058,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/kube-openapi";
-      rev =  "5e22f3d471e6f24ca20becfdffdc6206c7cecac8";
-      sha256 = "08drikf269fhlnrhc29v7rhxl1950d94rl5x8l11n0qf2v2ffwib";
+      rev =  "30be4d16710ac61bce31eb28a01054596fe6a9f1";
+      sha256 = "13pksn2xzyhrz569zihqy78y9ckn4sf4f4x31w1czfwbs87n00gf";
     };
   }
   {
@@ -878,8 +1067,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/kubernetes/utils";
-      rev =  "3a4a5477acf81b48e20870a3b9dc743f63c66730";
-      sha256 = "1f01ck7nvm9rmw1fkylbnr1cdd9byiagl9ni40j9p9gfy5v5nxk8";
+      rev =  "f07c713de88362aef7545072487d6118bd4a3d4a";
+      sha256 = "1y3j83mrh1nnh4hi9rn2fch160d62xs0pf2qhzwmxr7bgylm5qpw";
+    };
+  }
+  {
+    goPackagePath  = "moul.io/http2curl";
+    fetch = {
+      type = "git";
+      url = "https://github.com/moul/http2curl";
+      rev =  "5cd742060b0e0de91f875277b77dd7d7e68b23ca";
+      sha256 = "100c2yhlbn4lw3jd4z7n2y5fsj2dyivib37i95snkgzmsm7bjrwc";
     };
   }
   {
