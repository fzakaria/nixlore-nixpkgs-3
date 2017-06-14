From: "Ekaterina Vaartis" <TyanNN@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-httpd: fix mod_perl by refering to apacheHttpdPackages
Date: Wed, 14 Jun 2017 20:34:15 +0000
Message-ID: <26579.patch.f42371689305@nixpkgs.nixlore.dev>
In-Reply-To: <26579@nixpkgs.nixlore.dev>
References: <26579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26579/commits/f4237168930596edc7bb9166b3076e6da4c98f2d
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index ed77e0844769..1c3c7835d961 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -16,7 +16,7 @@ let
 
   phpMajorVersion = head (splitString "." php.version);
 
-  mod_perl = pkgs.mod_perl.override { apacheHttpd = httpd; };
+  mod_perl = pkgs.apacheHttpdPackages.mod_perl.override { apacheHttpd = httpd; };
 
   defaultListen = cfg: if cfg.enableSSL
     then [{ip = "*"; port = 443;}]
