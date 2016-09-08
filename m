From: "Matt Billenstein" <matt@vazor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx module: add upstream check module
Date: Thu, 08 Sep 2016 19:10:39 +0000
Message-ID: <18447.patch.a49133b07f95@nixpkgs.nixlore.dev>
In-Reply-To: <18447@nixpkgs.nixlore.dev>
References: <18447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18447/commits/a49133b07f95d48db98f3da00c24156746d2b712
X-GitHub-Login: mattbillenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 2785bd27d77e..743a7834c58f 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -127,4 +127,13 @@
       sha256 = "1psrb5v071idlplvbnaq904nlhqw1zrbw4aawfs278zcdmq67zn8";
     };
   };
+
+  upstream-check = {
+    src = fetchFromGitHub {
+      owner = "yaoweibin";
+      repo = "nginx_upstream_check_module";
+      rev = "10782eaff51872a8f44e65eed89bbe286004bcb1";
+      sha256 = "0h98a8kiw2qkqfavysm1v16kf4cs4h39j583wapif4p0qx3bbm89";
+    };
+  };
 }
