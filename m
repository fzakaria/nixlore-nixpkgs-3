From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/prometheus-minio-exporter: only inherit keys from minio if set
Date: Sun, 08 Oct 2017 10:48:54 +0000
Message-ID: <30216.patch.e7e4e0c3b6b0@nixpkgs.nixlore.dev>
In-Reply-To: <30216@nixpkgs.nixlore.dev>
References: <30216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30216/commits/e7e4e0c3b6b01e905f7411b793d5909720a93cf9
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/minio-exporter.nix  | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/minio-exporter.nix b/nixos/modules/services/monitoring/prometheus/minio-exporter.nix
index bc3967f86121..4314671523cf 100644
--- a/nixos/modules/services/monitoring/prometheus/minio-exporter.nix
+++ b/nixos/modules/services/monitoring/prometheus/minio-exporter.nix
@@ -37,26 +37,30 @@ in {
         '';
       };
 
-      minioAccessKey = mkOption {
+      minioAccessKey = mkOption ({
         type = types.str;
         example = "BKIKJAA5BMMU2RHO6IBB";
-        default = if config.services.minio.enable then config.services.minio.accessKey else null;
         description = ''
           The value of the Minio access key.
           It is required in order to connect to the server.
-          By default this uses the one from the local minio server if enabled.
+          By default this uses the one from the local minio server if enabled
+          and <literal>config.services.minio.accessKey</literal>.
         '';
-      };
+      } // optionalAttrs (config.services.minio.enable && config.services.minio.accessKey != "") {
+        default = config.services.minio.accessKey;
+      });
 
-      minioAccessSecret = mkOption {
+      minioAccessSecret = mkOption ({
         type = types.str;
-        default = if config.services.minio.enable then config.services.minio.secretKey else null;
         description = ''
           The calue of the Minio access secret.
           It is required in order to connect to the server.
-          By default this uses the one from the local minio server if enabled.
+          By default this uses the one from the local minio server if enabled
+          and <literal>config.services.minio.secretKey</literal>.
         '';
-      };
+      } // optionalAttrs (config.services.minio.enable && config.services.minio.secretKey != "") {
+        default = config.services.minio.secretKey;
+      });
 
       minioBucketStats = mkOption {
         type = types.bool;
