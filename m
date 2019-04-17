From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prometheus: add new ec2_sd_config options for prometheus2
Date: Wed, 17 Apr 2019 11:32:10 +0000
Message-ID: <59769.patch.84414b3ba70d@nixpkgs.nixlore.dev>
In-Reply-To: <59769@nixpkgs.nixlore.dev>
References: <59769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59769/commits/84414b3ba70d1af7670d46642a60081aa91e9d13
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a23db5db08206e77c2861107bfaf600b8ff7f5ce)
---
 .../monitoring/prometheus/default.nix         | 38 +++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 41519fe548fe..525b0b18cecf 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -322,12 +322,19 @@ let
           The AWS Region.
         '';
       };
+      endpoint = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Custom endpoint to be used.
+        '';
+      };
       access_key = mkOption {
         type = types.nullOr types.str;
         default = null;
         description = ''
           The AWS API key id. If blank, the environment variable
-          `AWS_ACCESS_KEY_ID` is used.
+          <literal>AWS_ACCESS_KEY_ID</literal> is used.
         '';
       };
       secret_key = mkOption {
@@ -335,7 +342,7 @@ let
         default = null;
         description = ''
           The AWS API key secret. If blank, the environment variable
-          `AWS_SECRET_ACCESS_KEY` is used.
+           <literal>AWS_SECRET_ACCESS_KEY</literal> is used.
         '';
       };
       profile = mkOption {
@@ -368,6 +375,32 @@ let
           rule.
         '';
       };
+      filters = mkOption {
+        type = types.nullOr (types.listOf promTypes.filter);
+        default = null;
+        description = ''
+          Filters can be used optionally to filter the instance list by other criteria.
+        '';
+      };
+    };
+  };
+
+  promTypes.filter = types.submodule {
+    options = {
+      name = mkOption {
+        type = types.str;
+        description = ''
+          See <link xlink:href="https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeInstances.html">this list</link>
+          for the available filters.
+        '';
+      };
+      value = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          Value of the filter.
+        '';
+      };
     };
   };
 
@@ -545,7 +578,6 @@ let
     };
   };
 
- 
 in {
   options = {
     services.prometheus = {
