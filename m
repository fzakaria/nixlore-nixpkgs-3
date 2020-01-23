From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus/nginx-exporter: Add nginx dependency
Date: Thu, 23 Jan 2020 13:23:37 +0000
Message-ID: <78364.patch.db29d6e65f61@nixpkgs.nixlore.dev>
In-Reply-To: <78364@nixpkgs.nixlore.dev>
References: <78364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78364/commits/db29d6e65f61cbcdf0458b5c08abcd508a6eb8f7
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/nginx.nix        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
index ba852fea4336..313198818415 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
@@ -32,7 +32,9 @@ in
     };
 
   };
-  serviceOpts = {
+  serviceOpts = rec {
+    after = [ "nginx.service" ];
+    requires = after;
     serviceConfig = {
       ExecStart = ''
         ${pkgs.prometheus-nginx-exporter}/bin/nginx-prometheus-exporter \
