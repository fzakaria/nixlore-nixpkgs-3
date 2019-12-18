From: "mudrii" <mudreac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update pulumi new version from 1.40 to 1.7.1 and update associated plugins
Date: Wed, 18 Dec 2019 13:32:29 +0000
Message-ID: <75870.patch.064abcef7a63@nixpkgs.nixlore.dev>
In-Reply-To: <75870@nixpkgs.nixlore.dev>
References: <75870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75870/commits/064abcef7a6340f726093a62fb459efd43556c43
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/data.nix  | 78 +++++++++++++++----------------
 pkgs/tools/admin/pulumi/update.sh | 10 ++--
 2 files changed, 44 insertions(+), 44 deletions(-)
 mode change 100644 => 100755 pkgs/tools/admin/pulumi/update.sh

diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
index 1edc80c24e2c..b955bc92d56e 100644
--- a/pkgs/tools/admin/pulumi/data.nix
+++ b/pkgs/tools/admin/pulumi/data.nix
@@ -1,50 +1,50 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
-{ }:
-{
-  version = "1.4.0";
-  pulumiPkgs = {
+{ }:                
+{                  
+  version = "1.7.1";      
+  pulumiPkgs = {      
     x86_64-linux = [
-      {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.4.0-linux-x64.tar.gz";
-        sha256 = "00ywy2ba4xha6gwd42i3fdrk1myivkd1r6ijdr2vkianmg524k6f";
-      }
-      {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v0.2.0-linux-amd64.tar.gz";
-        sha256 = "1hj4gysjipd091f106a7xz02g9cail5d11rn6j08m0xphg9cf3fn";
-      }
-      {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v1.4.1-linux-amd64.tar.gz";
-        sha256 = "0r6xpsb2riqmxwxw28lbi3xd7w4ds510gw99j1rr57h5b9bq19jj";
-      }
-      {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.2.3-linux-amd64.tar.gz";
-        sha256 = "0m7fajy3cy1agsz787ak548khwj8rwahs1ibaswqfyyw092iyzb9";
-      }
-      {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.7.0-linux-amd64.tar.gz";
-        sha256 = "1qw90l7h8yn06bz2l2995nbrc3svs223dm3ys1807amj4n2jyfwb";
-      }
-    ];
+      {                                                                                                               
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.7.1-linux-x64.tar.gz";
+        sha256 = "1ssaq3y0lbdni6drrv9ndxfql89zk3952yxi0cq24b80vcxfpsc7";
+      }           
+      {           
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v1.4.0-linux-amd64.tar.gz";
+        sha256 = "158wrmb132118swanqi5xw0jin2n0ih0knr4qa3yds81yciywz7d";
+      }             
+      {                      
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v2.1.0-linux-amd64.tar.gz";                
+        sha256 = "0cr4l0skq6mysi687kdf012qfdh758bjvvvp0kpf72qc2ynrj4xp";                                       
+      }             
+      {                                                       
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.4.1-linux-amd64.tar.gz";
+        sha256 = "1dknf3m647lw0jni604a483g7sgc20rcr6p4iyq0xj0qsxlr054m";
+      } 
+      {  
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.16.0-linux-amd64.tar.gz";
+        sha256 = "1rfnq3xzgns45p094g5qsdh0p5lvnrk5874pg86f6w8bg65dk9vp";
+      }
+    ];                   
     x86_64-darwin = [
-      {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.4.0-darwin-x64.tar.gz";
-        sha256 = "02vqw9gn17dy3rfh0j00k9f827l42g3nl3rhlcbc8jbgx3n9c9qy";
+      {           
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.7.1-darwin-x64.tar.gz";
+        sha256 = "1yl2b5vhnpswc9qnidk9869qm9cpzzy0416fc7wahqx3c1x1nl4c";
       }
-      {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v0.2.0-darwin-amd64.tar.gz";
-        sha256 = "077j9fp8ix00rcqrq8qxk3kvz6gz6sknzb2iv3qjvkh6yh292mz3";
-      }
-      {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v1.4.1-darwin-amd64.tar.gz";
-        sha256 = "1i2vf3bxwf8awvw183hq9bbnmznda1jpv1zqghgz2ybx4s0915nx";
+      {         
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v1.4.0-darwin-amd64.tar.gz";
+        sha256 = "0lh2v5lj677iyskqj6ka6p1633mvv72ix5zm8p2zv8xylbm86dgg";
+      } 
+      {                     
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v2.1.0-darwin-amd64.tar.gz";
+        sha256 = "1vl62r121rywmk71wk1a00rg7wcm4fbj1by7wsf7xkg87wh4mrvk";                                                     
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.2.3-darwin-amd64.tar.gz";
-        sha256 = "123czx1c31r5r91k2jhdgmnffypnl8w1a6h9mr2rdhwgbx8hzq40";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.4.1-darwin-amd64.tar.gz";
+        sha256 = "1k79kq2rbfayi75xyfsmr7qkmics285yg8h4ihw72sjslm2mx3yi";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.7.0-darwin-amd64.tar.gz";
-        sha256 = "0cl0vakppxi0v8ym8b4fzhzb10nl84wd0vfik8gpfwsg7zwdzhlp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.16.0-darwin-amd64.tar.gz";
+        sha256 = "0fcq2jpggmwm2i7aff117pm8lwx407bqw7522z1mlfcxiz4prx8y";
       }
     ];
   };
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
old mode 100644
new mode 100755
index 7cb500ee9d32..bd686cefbaac
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -1,13 +1,13 @@
 #!/usr/bin/env bash
 
-VERSION="1.4.0"
+VERSION="1.7.1"
 
 declare -A plugins
 plugins=(
-    ["aws"]="1.7.0"
-    ["gcp"]="1.4.1"
-    ["kubernetes"]="1.2.3"
-    ["random"]="0.2.0"
+    ["aws"]="1.16.0"
+    ["gcp"]="2.1.0"
+    ["kubernetes"]="1.4.1"
+    ["random"]="1.4.0"
 )
 
 function genMainSrc() {
