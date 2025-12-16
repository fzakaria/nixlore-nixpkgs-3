From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nginx: don't lint config in failing config specialisation
Date: Tue, 16 Dec 2025 21:41:57 +0000
Message-ID: <471466.patch.d488ea2fb205@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/d488ea2fb20559b242bc62a0fc7a576a5d9dace8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a test for the nginx reload behavior, not for gixy.
---
 nixos/tests/nginx/basic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nginx/basic.nix b/nixos/tests/nginx/basic.nix
index 65d9ea872e04..e050c5b0f403 100644
--- a/nixos/tests/nginx/basic.nix
+++ b/nixos/tests/nginx/basic.nix
@@ -83,6 +83,7 @@
             };
 
             reloadWithErrorsSystem.configuration = {
+              services.nginx.checkConfig.enable = false;
               services.nginx.package = lib.mkForce pkgs.nginxMainline;
               services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".proxyPass = ";;;";
             };
