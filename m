From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fancontrol: don't pass the PIDFile to systemd
Date: Sun, 27 Oct 2019 07:48:52 +0000
Message-ID: <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
In-Reply-To: <72065@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065/commits/b9a4fdf6ca3eb44d0eafc5c0cfa0d4f2e5225589
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/fancontrol.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index 6b7f039c6949..bb4541a784da 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -38,7 +38,6 @@ in{
 
       serviceConfig = {
         Type = "simple";
-        PIDFile = "/run/fancontrol.pid";
         ExecStart = "${pkgs.lm_sensors}/sbin/fancontrol ${configFile}";
       };
     };
