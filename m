From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dnsmasq: enable strictDeps
Date: Fri, 25 Dec 2026 19:14:21 +0000
Message-ID: <607343.patch.ed28b0f40ebc@nixpkgs.nixlore.dev>
In-Reply-To: <607343@nixpkgs.nixlore.dev>
References: <607343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607343/commits/ed28b0f40ebc87204ea7136b4a1be8bd11be47e8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmasq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index e757543b412a..addaa864b535 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -99,6 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
     nftables
   ];
 
+  strictDeps = true;
+
   passthru.tests = {
     prometheus-exporter = nixosTests.prometheus-exporters.dnsmasq;
 
