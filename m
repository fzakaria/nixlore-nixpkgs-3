From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] few fixes
Date: Sun, 22 Dec 2019 17:04:12 +0000
Message-ID: <76179.patch.0bffedfca62d@nixpkgs.nixlore.dev>
In-Reply-To: <76179@nixpkgs.nixlore.dev>
References: <76179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76179/commits/0bffedfca62dcce940f36510bb20ecdc1c6a5a28
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b4a039644b75..164a8bf9ba48 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -684,7 +684,7 @@ in
       stopIfChanged = false;
       preStart = ''
         ${cfg.preStart}
-        ${cfg.package}/bin/nginx -c '${configPath}' -p '${cfg.stateDir}' -t
+        ${execCommand} -t
       '';
       serviceConfig = {
         ExecStart = execCommand;
@@ -711,11 +711,11 @@ in
       wants = [ "nginx.service" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ configFile ];
-      stopIfChanged = false;
       serviceConfig.Type = "oneshot";
+      serviceConfig.TimeoutStartSec = 60;
       script = ''
         if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
-          ${execCommand} -s reload && \
+          ${execCommand} -t && \
             ${pkgs.systemd}/bin/systemctl reload nginx.service
         fi
       '';
