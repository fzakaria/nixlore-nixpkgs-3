From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pumpio service: adjust upload directory config for 3.0.0
Date: Mon, 06 Mar 2017 21:03:02 +0000
Message-ID: <23568.patch.c74309a27e22@nixpkgs.nixlore.dev>
In-Reply-To: <23568@nixpkgs.nixlore.dev>
References: <23568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23568/commits/c74309a27e22a6c0b461a5ff37b1da01ad1d3cb6
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes are backwards compatible.
---
 nixos/modules/services/web-apps/pump.io.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pump.io.nix b/nixos/modules/services/web-apps/pump.io.nix
index b7c64bc6940b..b946aa28477f 100644
--- a/nixos/modules/services/web-apps/pump.io.nix
+++ b/nixos/modules/services/web-apps/pump.io.nix
@@ -57,7 +57,8 @@ let
     smtpfrom = cfg.smtpFrom;
 
     nologger = false;
-    uploaddir =  "${dataDir}/uploads";
+    enableUploads = cfg.enableUploads;
+    datadir = dataDir;
     debugClient = false;
     firehose = cfg.firehose;
     disableRegistration = cfg.disableRegistration;
@@ -152,6 +153,15 @@ in
         '';
       };
 
+      enableUploads = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          If you want to disable file uploads, set this to false. Uploaded files will be stored
+          in ${dataDir}/uploads.
+        '';
+      };
+
       sslKey = mkOption {
         type = types.path;
         example = "${dataDir}/myserver.key";
@@ -341,7 +351,15 @@ in
       { description = "pump.io social network stream server";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
+
+        preStart = ''
+          mkdir -p ${dataDir}/uploads
+          chown pumpio:pumpio ${dataDir}/uploads
+          chmod 770 ${dataDir}/uploads
+        '';
+
         serviceConfig.ExecStart = "${pkgs.pumpio}/bin/pump -c /etc/pump.io.json";
+        PermissionsStartOnly = true;
         serviceConfig.User = if cfg.port < 1024 then "root" else user;
         serviceConfig.Group = user;
       };
