From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/tests/wrappers: adopt
Date: Mon, 21 Dec 2026 11:50:33 +0000
Message-ID: <605470.patch.6911182bc4b2@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/6911182bc4b2c4eab11013aedd3da94edcae6a4c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wrappers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
index fdaab3f7aed2..03a436fd20cb 100644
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
