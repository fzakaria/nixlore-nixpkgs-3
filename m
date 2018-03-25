From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Fix letsencrypt test nginx servernames
Date: Sun, 25 Mar 2018 11:25:17 +0000
Message-ID: <37759.patch.8ba63d9ae96e@nixpkgs.nixlore.dev>
In-Reply-To: <37759@nixpkgs.nixlore.dev>
References: <37759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37759/commits/8ba63d9ae96e18c9e84d779379a4681210aef5fe
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/letsencrypt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/common/letsencrypt.nix b/nixos/tests/common/letsencrypt.nix
index 10cde45d18a8..9767b4a01f96 100644
--- a/nixos/tests/common/letsencrypt.nix
+++ b/nixos/tests/common/letsencrypt.nix
@@ -386,6 +386,7 @@ in {
 
     services.nginx.enable = true;
     services.nginx.recommendedProxySettings = true;
+    services.nginx.appendHttpConfig = "server_names_hash_bucket_size 64;";
     services.nginx.virtualHosts.${wfeDomain} = {
       onlySSL = true;
       enableACME = false;
