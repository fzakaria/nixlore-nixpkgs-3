From: "Casey Ransom" <casey@dailykos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] datadog-agent: 6.11.2 -> 6.14.0
Date: Mon, 16 Sep 2019 18:55:44 +0000
Message-ID: <68933.patch.50ac6992d7f1@nixpkgs.nixlore.dev>
In-Reply-To: <68933@nixpkgs.nixlore.dev>
References: <68933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68933/commits/50ac6992d7f1d64bc5a02cdfdb311ace3892df75
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dd-agent/datadog-agent-deps.nix           | 105 +++++++++++++-----
 .../networking/dd-agent/datadog-agent.nix     |   6 +-
 2 files changed, 78 insertions(+), 33 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent-deps.nix b/pkgs/tools/networking/dd-agent/datadog-agent-deps.nix
index 1121ec0405c1..2f1bee894438 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent-deps.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent-deps.nix
@@ -14,8 +14,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/DataDog/agent-payload";
-      rev =  "c76e9d5be7457cafb7b3e056c6e8ae127b1f0431";
-      sha256 = "0wva55yz5gs5gw23icz1z23hwhjw5vmijx4aa3fp3bq6pi63s873";
+      rev =  "997110e4ab87b03a1457ab0532c4b1745e543e54";
+      sha256 = "0vhfrwnxmmsa4mjjr235jss1vlnds30gkpvwgfs1bpfml56gms9y";
     };
   }
   {
@@ -36,6 +36,15 @@
       sha256 = "195z5g8gdxcx4cq51p2xqha3j8m7mk5d5lr6i3hbaxp948hgc8dh";
     };
   }
+  {
+    goPackagePath  = "github.com/DataDog/gopsutil";
+    fetch = {
+      type = "git";
+      url = "https://github.com/DataDog/gopsutil";
+      rev =  "833e93ecbcfd25e491eceea5e42c49c22dac7ed1";
+      sha256 = "03bcm45544b1mg75hxyv6gghn21mshmqy6rz6yk5ill2kx63iy9k";
+    };
+  }
   {
     goPackagePath  = "github.com/DataDog/mmh3";
     fetch = {
@@ -50,8 +59,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/DataDog/viper";
-      rev =  "v1.5.0";
-      sha256 = "1sv0xvmfaif7zpfwk0j6qf11hxnfdsb2zfj63b9zx7l0zzhjzh06";
+      rev =  "0d6ea091c7f3660c643588f92960e87b0601ab74";
+      sha256 = "0zjwqzi0kbg02bgdjc0sra1krk6vh8lwh83f83pgqb03b755k77k";
     };
   }
   {
@@ -59,8 +68,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/DataDog/zstd";
-      rev =  "aebefd9fcb99f22cd691ef778a12ed68f0e6a1ab";
-      sha256 = "06wphl43ji23c0cmmm6fd3wszbwq36mdp1jarak2a6hmxl6yf0b8";
+      rev =  "2b373cbe6ac0c8e6960bbd18026ceb269eef89f5";
+      sha256 = "157kh7w173igxbypknmr8hc8934ykmnb02pkb76k1jwq4sphn8qj";
+    };
+  }
+  {
+    goPackagePath  = "github.com/DataDog/zstd.v1.3";
+    fetch = {
+      type = "git";
+      url = "https://github.com/DataDog/zstd";
+      rev =  "69c5189b6513b1503c9c5332fb2e96362e51d547";
+      sha256 = "0zh326d9rqx9wqbw14nm7c28di90b6kn5svqiv1pzj10qjgcl0w0";
     };
   }
   {
@@ -131,8 +149,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/beevik/ntp";
-      rev =  "cb3dae3a7588ae35829eb5724df611cd75152fba";
-      sha256 = "0nc6f7d0xw23y18z9qxrmm8kvnywihassyk706mn9v4makmhalnz";
+      rev =  "62c80a04de2086884d8296004b6d74ee1846c582";
+      sha256 = "08adn8fpnp33x9gbfn83p6g3053mzvgaqdizbgb0xmfzll3q4yaw";
+    };
+  }
+  {
+    goPackagePath  = "github.com/benesch/cgosymbolizer";
+    fetch = {
+      type = "git";
+      url = "https://github.com/benesch/cgosymbolizer";
+      rev =  "bec6fe6e597bfeb28b9d8c0b998772635fceea8b";
+      sha256 = "053bprj37x54dvk85xakx0472pzajd8nxrpssgk88p1gji49ksaf";
     };
   }
   {
@@ -387,6 +414,15 @@
       sha256 = "0v8msvg38r8d1iiq2i5r4xyfx0invhc941kjrsg5gzwvagv55inv";
     };
   }
+  {
+    goPackagePath  = "github.com/florianl/go-conntrack";
+    fetch = {
+      type = "git";
+      url = "https://github.com/florianl/go-conntrack";
+      rev =  "6d50e184fe3ef7ba0640303db5e6a5610bf4a297";
+      sha256 = "1jchkz8fgx0hdl00pjr66zd78mic8khsa20hkpdr8zkbnflv9spi";
+    };
+  }
   {
     goPackagePath  = "github.com/fsnotify/fsnotify";
     fetch = {
@@ -639,6 +675,15 @@
       sha256 = "17crpqmn51fqcz0j1vi4grwwiaqpvc3zhl102hn5sy7s2lmdf630";
     };
   }
+  {
+    goPackagePath  = "github.com/ianlancetaylor/cgosymbolizer";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ianlancetaylor/cgosymbolizer";
+      rev =  "f5072df9c550dc687157e5d7efb50825cdf8f0eb";
+      sha256 = "0hd4z9g9ydj43rij2qvcrs2zzfcvgai5b6wsc8fxfhg3n135di62";
+    };
+  }
   {
     goPackagePath  = "github.com/imdario/mergo";
     fetch = {
@@ -657,6 +702,15 @@
       sha256 = "1mn0kg48xkd74brf48qf5hzp0bc6g8cf5a77w895rl3qnlpfw152";
     };
   }
+  {
+    goPackagePath  = "github.com/iovisor/gobpf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/DataDog/gobpf";
+      rev =  "dfb11c17a0746e78b1bd96b6eea766f2a4a2ce8a";
+      sha256 = "1ngnrhynzk5bwv48mg7gl4sfydca11qxjh6xha83l6k07xygjx6w";
+    };
+  }
   {
     goPackagePath  = "github.com/jmespath/go-jmespath";
     fetch = {
@@ -756,6 +810,15 @@
       sha256 = "1d0c1isd2lk9pnfq2nk0aih356j30k3h1gi2w0ixsivi5csl7jya";
     };
   }
+  {
+    goPackagePath  = "github.com/mdlayher/netlink";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mdlayher/netlink";
+      rev =  "0087c778e46953b58a4434583a8274f8e8aa2b78";
+      sha256 = "07mr9bwqqljra0jq9bzjzipsfir041f5arnq1ijr5gm79x1qc43f";
+    };
+  }
   {
     goPackagePath  = "github.com/mholt/archiver";
     fetch = {
@@ -783,15 +846,6 @@
       sha256 = "1aqk9qr46bwgdc5j7n7als61xvssvyjf4qzfsvhacl4izpygqnw7";
     };
   }
-  {
-    goPackagePath  = "github.com/mitchellh/reflectwalk";
-    fetch = {
-      type = "git";
-      url = "https://github.com/mitchellh/reflectwalk";
-      rev =  "63d60e9d0dbc60cf9164e6510889b0db6683d98c";
-      sha256 = "1hpq6sjr6l1h25x68mz13q7sd52dv1mjfxbl5p7m3j7cv85khnvc";
-    };
-  }
   {
     goPackagePath  = "github.com/modern-go/concurrent";
     fetch = {
@@ -990,15 +1044,6 @@
       sha256 = "0i7mxg9hz8ymglq2xcwwswy1pvcr53qd57lzcdlf3d5bjki73a4w";
     };
   }
-  {
-    goPackagePath  = "github.com/sbinet/go-python";
-    fetch = {
-      type = "git";
-      url = "https://github.com/sbinet/go-python";
-      rev =  "f976f61134dc6f5b4920941eb1b0e7cec7e4ef4c";
-      sha256 = "15l7wip7kr1z6v3315m9y0070wmwq447q7gwz6490xwnclrq85kl";
-    };
-  }
   {
     goPackagePath  = "github.com/shirou/gopsutil";
     fetch = {
@@ -1175,8 +1220,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sys";
-      rev =  "7138fd3d9dc8335c567ca206f4333fb75eb05d56";
-      sha256 = "09xgxk0d9b88m18sriy4f2l6qavicznxkgsbvjyv56x24r4kmiq0";
+      rev =  "61b9204099cb1bebc803c9ffb9b2d3acd9d457d9";
+      sha256 = "110carnw1rxk9awbcdbg5is0zl28vynm649y7rza36pg1vlv8rrh";
     };
   }
   {
@@ -1256,8 +1301,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/go-yaml/yaml";
-      rev =  "d670f9405373e636a5a2765eea47fac0c9bc91a4";
-      sha256 = "1w1xid51n8v1mydn2m3vgggw8qgpd5a5sr62snsc77d99fpjsrs0";
+      rev =  "51d6538a90f86fe93ac480b35f37b2be17fef232";
+      sha256 = "01wj12jzsdqlnidpyjssmj0r4yavlqy7dwrg7adqd8dicjc4ncsa";
     };
   }
   {
diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index a83274188c02..6d47219afb1b 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -7,14 +7,14 @@ let
 
 in buildGoPackage rec {
   pname = "datadog-agent";
-  version = "6.11.2";
+  version = "6.14.0";
   owner   = "DataDog";
   repo    = "datadog-agent";
 
   src = fetchFromGitHub {
     inherit owner repo;
     rev    = version;
-    sha256 = "1dwdiaf357l9c6b2cps5mdyfma3c1mp96zzxg1826fvz3x8ix68z";
+    sha256 = "1d3j5cv7y6aw8vkxv43z68h7wzpxz7nk8xsq5fxkzsxb1jrn2s3b";
   };
 
   subPackages = [
@@ -59,7 +59,7 @@ in buildGoPackage rec {
   postInstall = ''
     mkdir -p $bin/${python.sitePackages} $bin/share/datadog-agent
     cp -R $src/cmd/agent/dist/conf.d $bin/share/datadog-agent
-    cp -R $src/cmd/agent/dist/{checks,utils,config.py} $bin/${python.sitePackages}
+    cp -R $src/cmd/agent/dist/{utils,config.py} $bin/${python.sitePackages}
 
     cp -R $src/pkg/status/dist/templates $bin/share/datadog-agent
 
