From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Infinoted service: Fix merging of extraConfig
Date: Thu, 24 Nov 2016 15:17:02 +0000
Message-ID: <20690.patch.8615627bb748@nixpkgs.nixlore.dev>
In-Reply-To: <20690@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690/commits/8615627bb748c3a9a9038e65a0ce7d56e9b917c8
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index 4d56884bcb26..a40f5d039453 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -74,7 +74,7 @@ in {
     };
 
     extraConfig = mkOption {
-      type = types.str;
+      type = types.lines;
       default = ''
         [autosave]
         interval=10
