From: =?utf-8?b?R2l1bW8gWC4gQ2xhbmpvciAo5ZOG5ZWm5q+U54yrL+WFsOWogeS4vik=?= <cjxgm@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd.nspawn: fix missing suffix
Date: Tue, 04 Jul 2017 13:33:19 +0000
Message-ID: <27117.patch.87cbb862148f@nixpkgs.nixlore.dev>
In-Reply-To: <27117@nixpkgs.nixlore.dev>
References: <27117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27117/commits/87cbb862148fac257c991949f6cebd9ce6c51a2a
X-GitHub-Login: cjxgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix files placed in `/etc/systemd/nspawn/` missing `.nspawn` suffix
---
 nixos/modules/system/boot/systemd-nspawn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 8fa9f8b795e5..64b3b8b584e3 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -110,7 +110,7 @@ in {
 
   config =
     let
-      units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg;
+      units = mapAttrs' (n: v: let nspawnFile = "${n}.nspawn"; in nameValuePair nspawnFile (instanceToUnit nspawnFile v)) cfg;
     in mkIf (cfg != {}) {
 
       environment.etc."systemd/nspawn".source = generateUnits "nspawn" units [] [];
