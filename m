From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lact: add keenanweaver to maintainers
Date: Wed, 23 Dec 2026 20:11:24 +0000
Message-ID: <606606.patch.a3b55b0b5e0a@nixpkgs.nixlore.dev>
In-Reply-To: <606606@nixpkgs.nixlore.dev>
References: <606606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606606/commits/a3b55b0b5e0aa983e954b56afceec9756fb1477b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/lact.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index 6c998ffe2790..4af513868b3b 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -21,7 +21,10 @@ let
   '';
 in
 {
-  meta.maintainers = [ lib.maintainers.johnrtitor ];
+  meta.maintainers = with lib.maintainers; [
+    johnrtitor
+    keenanweaver
+  ];
 
   options.services.lact = {
     enable = lib.mkEnableOption null // {
