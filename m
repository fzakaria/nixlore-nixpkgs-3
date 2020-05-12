From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus: Use types.port for port
Date: Tue, 12 May 2020 20:19:52 +0000
Message-ID: <87700.patch.5d2a465addfe@nixpkgs.nixlore.dev>
In-Reply-To: <87700@nixpkgs.nixlore.dev>
References: <87700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87700/commits/5d2a465addfe0ecc0cee9cb6a1514c4089e5a9ae
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index c64ab448e0ea..cbd4cc452a79 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -490,7 +490,7 @@ in {
     };
 
     port = mkOption {
-      type = types.int;
+      type = types.port;
       default = 9090;
       description = ''
         Port to listen on.
