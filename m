From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clamav module: allow configuring whether clamav runs with a private /tmp
Date: Sun, 31 Dec 2017 02:46:08 +0000
Message-ID: <33228.patch.f0e6bd32d96a@nixpkgs.nixlore.dev>
In-Reply-To: <33228@nixpkgs.nixlore.dev>
References: <33228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33228/commits/f0e6bd32d96a22f46686e93c35012aa8da7b02f9
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/clamav.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index 7de2d121e76c..957252db59af 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -43,6 +43,14 @@ in
             configuration file.
           '';
         };
+
+        privateTmp = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Whether to run clamd with a private /tmp.
+          '';
+        };
       };
       updater = {
         enable = mkEnableOption "ClamAV freshclam updater";
@@ -110,7 +118,7 @@ in
       serviceConfig = {
         ExecStart = "${pkg}/bin/clamd";
         ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
-        PrivateTmp = "yes";
+        PrivateTmp = if cfg.daemon.privateTmp then "yes" else "no";
         PrivateDevices = "yes";
         PrivateNetwork = "yes";
       };
