From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] Change default syncserver listen.port to a safer one.
Date: Thu, 11 Dec 2014 23:07:06 +0000
Message-ID: <5301.patch.0d13ea0131cf@nixpkgs.nixlore.dev>
In-Reply-To: <5301@nixpkgs.nixlore.dev>
References: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301/commits/0d13ea0131cf43e7adccc437df4be8fa75ed9d3e
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firefox/sync-server.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
index b357eac98b91..58b07e51387e 100644
--- a/nixos/modules/services/networking/firefox/sync-server.nix
+++ b/nixos/modules/services/networking/firefox/sync-server.nix
@@ -50,7 +50,8 @@ in
 
       listen.address = mkOption {
         type = types.str;
-        default = "0.0.0.0";
+        default = "127.0.0.1";
+        example = "0.0.0.0";
         description = ''
           Address on which the sync server listen to.
         '';
