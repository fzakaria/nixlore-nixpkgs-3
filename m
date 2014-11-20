From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] scollector should talk to Bosun, not OpenTSDB
Date: Thu, 20 Nov 2014 15:07:04 +0000
Message-ID: <5064.patch.0b0c2bddca4d@nixpkgs.nixlore.dev>
In-Reply-To: <5064@nixpkgs.nixlore.dev>
References: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064/commits/0b0c2bddca4d8044cf123b8aeb8ba15002a62232
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/scollector.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/scollector.nix b/nixos/modules/services/monitoring/scollector.nix
index 3d52631538b0..ca0cbd97d892 100644
--- a/nixos/modules/services/monitoring/scollector.nix
+++ b/nixos/modules/services/monitoring/scollector.nix
@@ -44,11 +44,11 @@ in {
         '';
       };
 
-      opentsdbHost = mkOption {
+      bosunHost = mkOption {
         type = types.string;
-        default = "localhost:4242";
+        default = "localhost:8070";
         description = ''
-          Host and port of the OpenTSDB database that will store the collected
+          Host and port of the bosun server that will store the collected
           data.
         '';
       };
@@ -70,7 +70,7 @@ in {
         User = cfg.user;
         Group = cfg.group;
         ExecStart = ''
-          ${cfg.package}/bin/scollector -h=${cfg.opentsdbHost}
+          ${cfg.package}/bin/scollector -h=${cfg.bosunHost}
         '';
       };
     };
