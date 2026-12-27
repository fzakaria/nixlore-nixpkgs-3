From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] dnsmasq: enable strictDeps
Date: Sun, 27 Dec 2026 04:25:52 +0000
Message-ID: <607904.patch.d9ef319e41b4@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/d9ef319e41b409595c45ed2c9882f2cbf7522c2e
X-GitHub-Login: vpayno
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
 
