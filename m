From: "Ihar Hrachyshka" <ihrachys@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epkowa: added missing hw attr for network plugin
Date: Wed, 01 May 2019 02:40:35 +0000
Message-ID: <60568.patch.daaf9f387a86@nixpkgs.nixlore.dev>
In-Reply-To: <60568@nixpkgs.nixlore.dev>
References: <60568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60568/commits/daaf9f387a869b1b3193eff461cc721cdc2723b0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epkowa/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
index 2463c9b56802..d865a8906cfb 100644
--- a/pkgs/misc/drivers/epkowa/default.nix
+++ b/pkgs/misc/drivers/epkowa/default.nix
@@ -184,6 +184,7 @@ let plugins = {
       '';
     passthru = {
       registrationCommand = "";
+      hw = "network";
     };
 
     meta = common_meta // { description = "iscan network plugin"; };
