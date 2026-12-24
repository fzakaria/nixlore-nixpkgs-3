From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nixos/tests/wrappers: adopt
Date: Thu, 24 Dec 2026 09:07:32 +0000
Message-ID: <606823.patch.47144db14e4b@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/47144db14e4bd2c2f1dca6ca4cf49e7fa25d8f7b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wrappers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
index 83c155fce1b0..5bff5f79ec37 100644
--- a/nixos/tests/wrappers.nix
+++ b/nixos/tests/wrappers.nix
@@ -38,6 +38,8 @@ in
 {
   name = "wrappers";
 
+  meta.maintainers = with lib.maintainers; [ grimmauld ];
+
   nodes.machine =
     { lib, pkgs, ... }:
     {
