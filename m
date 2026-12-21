From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/tests/wrappers: adopt
Date: Mon, 21 Dec 2026 11:50:33 +0000
Message-ID: <605470.patch.d906aef48f47@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/d906aef48f472e3280991570f8cb55fe5967ec8c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wrappers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
index 3b49360a78bd..711567a5167c 100644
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
