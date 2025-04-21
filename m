From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ddns-go: add nixosTest
Date: Mon, 21 Apr 2025 17:24:25 +0000
Message-ID: <400571.patch.e1adffc2825e@nixpkgs.nixlore.dev>
In-Reply-To: <400571@nixpkgs.nixlore.dev>
References: <400571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400571/commits/e1adffc2825ece051d88bce2e5ea33b649c4f690
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-go/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dd/ddns-go/package.nix b/pkgs/by-name/dd/ddns-go/package.nix
index 67fc2154a361..9ca9c10b2c02 100644
--- a/pkgs/by-name/dd/ddns-go/package.nix
+++ b/pkgs/by-name/dd/ddns-go/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,6 +25,8 @@ buildGoModule (finalAttrs: {
   # network required
   doCheck = false;
 
+  passthru.tests = { inherit (nixosTests) ddns-go; };
+
   meta = {
     homepage = "https://github.com/jeessy2/ddns-go";
     description = "Simple and easy to use DDNS";
