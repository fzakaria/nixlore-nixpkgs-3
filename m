From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/networking: add hostnameInHosts option
Date: Sat, 03 Mar 2018 19:09:36 +0000
Message-ID: <36261.patch.5324c7d73eb3@nixpkgs.nixlore.dev>
In-Reply-To: <36261@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261/commits/5324c7d73eb3535756f403ff21f99914dd70675d
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 0790b53b21a8..fcd80da4cb02 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -43,6 +43,14 @@ in
       '';
     };
 
+    networking.hostnameInHosts = lib.mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether or not to include this machine's hostname in <filename>/etc/hosts</filename>.
+      '';
+    };
+
     networking.hostConf = lib.mkOption {
       type = types.lines;
       default = "multi on";
@@ -213,9 +221,11 @@ in
               otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
           in
           ''
-            127.0.0.1 ${cfg.hostName}
-            ${optionalString cfg.enableIPv6 ''
-              ::1 ${userLocalHosts6} ${cfg.hostName}
+            ${optionalString cfg.hostnameInHosts ''
+              127.0.0.1 ${cfg.hostName}
+              ${optionalString cfg.enableIPv6 ''
+                ::1 ${userLocalHosts6} ${cfg.hostName}
+              ''}
             ''}
             127.0.0.1 ${userLocalHosts} localhost
             ${optionalString cfg.enableIPv6 ''
