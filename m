From: "Akshay Kakatkar" <me@kakatkarakshay.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: keep routes and routing policy rules under systemd-networkd
Date: Mon, 21 Dec 2026 19:33:50 +0000
Message-ID: <605664.patch.2a55de04bd90@nixpkgs.nixlore.dev>
In-Reply-To: <605664@nixpkgs.nixlore.dev>
References: <605664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605664/commits/2a55de04bd90b7bf86265d193acdfd7ed5bfc0ec
X-GitHub-Login: KakatkarAkshay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-opus-5-6)
---
 nixos/modules/services/networking/netbird.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..41efd3e9d5dc 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -571,6 +571,12 @@ in
         )
       );
 
+      # Prevent networkd from clearing NetBird's routes and routing policy rules, as `netbird service install` does.
+      systemd.network.config.networkConfig = {
+        ManageForeignRoutes = mkDefault false;
+        ManageForeignRoutingPolicyRules = mkDefault false;
+      };
+
       environment.etc = toClientAttrs (
         client:
         nameValuePair "${client.dir.baseName}/config.d/50-nixos.json" {
