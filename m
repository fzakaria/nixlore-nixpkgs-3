From: "David Smith" <shmish111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] elasticsearchPlugins.discovery-ec2: init at 6.3.2
Date: Fri, 03 Aug 2018 09:04:00 +0000
Message-ID: <44389.patch.806ab02d95de@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389/commits/806ab02d95deea9c302865b786893116dcfb6d17
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/elasticsearch/plugins.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index fa0f9b32ce95..b3141ee807d1 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -38,6 +38,20 @@ in {
     };
   };
 
+  discovery-ec2 = esPlugin {
+    name = "elasticsearch-discovery-ec2-${version}";
+    pluginName = "discovery-ec2";
+    version = "${elk6Version}";
+    src = pkgs.fetchurl {
+      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/discovery-ec2/discovery-ec2-${elk6Version}.zip";
+      sha256 = "1i7ksy69132sr84h51lamgq967yz3a3dw0b54nckxpqwad9pcpj0";
+    };
+    meta = {
+      homepage = https://github.com/elastic/elasticsearch/tree/master/plugins/discovery-ec2;
+      description = "The EC2 discovery plugin uses the AWS API for unicast discovery.";
+      license = licenses.asl20;
+    };
+  };
 
   search_guard = esPlugin rec {
     name = "elastic-search-guard-${version}";
