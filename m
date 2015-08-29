From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] prometheus-nginx-exporter: fold into go-packages.nix
Date: Sat, 29 Aug 2015 21:52:07 +0000
Message-ID: <9539.patch.612248829736@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539/commits/6122488297369518cb2bf1b876f9fdf072a27924
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/nginx_exporter/default.nix     | 29 -------------------
 pkgs/top-level/all-packages.nix               |  3 +-
 pkgs/top-level/go-packages.nix                | 16 ++++++++++
 3 files changed, 17 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/prometheus/nginx_exporter/default.nix

diff --git a/pkgs/servers/monitoring/prometheus/nginx_exporter/default.nix b/pkgs/servers/monitoring/prometheus/nginx_exporter/default.nix
deleted file mode 100644
index b716bdd17227..000000000000
--- a/pkgs/servers/monitoring/prometheus/nginx_exporter/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, goPackages, fetchFromGitHub }:
-
-let self = goPackages.buildGoPackage rec {
-  name = "prometheus-nginx-exporter-${version}";
-  version = "git-2015-06-01";
-  goPackagePath = "github.com/discordianfish/nginx_exporter";
-
-  src = fetchFromGitHub {
-    owner = "discordianfish";
-    repo = "nginx_exporter";
-    rev = "2cf16441591f6b6e58a8c0439dcaf344057aea2b";
-    sha256 = "0p9j0bbr2lr734980x2p8d67lcify21glwc5k3i3j4ri4vadpxvc";
-  };
-
-  buildInputs = [
-    goPackages.prometheus.client_golang
-    goPackages.prometheus.log
-  ];
-
-  meta = with lib; {
-    description = "Metrics relay from nginx stats to Prometheus";
-    homepage = https://github.com/discordianfish/nginx_exporter;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ benley ];
-    platforms = platforms.unix;
-  };
-};
-
-in self.bin
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a483fa24293..9a623ecb45a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9204,9 +9204,8 @@ let
   prometheus-haproxy-exporter = goPackages.prometheus.haproxy-exporter.bin;
   prometheus-mesos-exporter = goPackages.prometheus.mesos-exporter.bin;
   prometheus-mysqld-exporter = goPackages.prometheus.mysqld-exporter.bin;
+  prometheus-nginx-exporter = goPackages.prometheus.nginx-exporter.bin;
 
-  prometheus-nginx-exporter =
-    callPackage ../servers/monitoring/prometheus/nginx_exporter { };
   prometheus-node-exporter =
     callPackage ../servers/monitoring/prometheus/node_exporter { };
   prometheus-pushgateway =
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 6dfa51921769..508862007320 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2105,6 +2105,22 @@ let
     };
   };
 
+  prometheus.nginx-exporter = buildFromGitHub {
+    rev = "2cf16441591f6b6e58a8c0439dcaf344057aea2b";
+    date = "2015-06-01";
+    owner = "discordianfish";
+    repo = "nginx_exporter";
+    sha256 = "0p9j0bbr2lr734980x2p8d67lcify21glwc5k3i3j4ri4vadpxvc";
+    buildInputs = [ prometheus.client_golang prometheus.log ];
+    meta = with stdenv.lib; {
+      description = "Metrics relay from nginx stats to Prometheus";
+      homepage = https://github.com/discordianfish/nginx_exporter;
+      license = licenses.asl20;
+      maintainers = with maintainers; [ benley ];
+      platforms = platforms.unix;
+    };
+  };
+
   prometheus.procfs = buildFromGitHub {
     rev    = "c91d8eefde16bd047416409eb56353ea84a186e4";
     date   = "2015-06-16";
