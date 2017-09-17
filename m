From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Improve error messagewq
Date: Sun, 17 Sep 2017 18:26:10 +0000
Message-ID: <29503.patch.175bf3ed80d9@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503/commits/175bf3ed80d90e542ef6d6daacf5c6da2bb80aea
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 0801a01d407b..3638dc2ce43b 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -194,7 +194,7 @@ in
       {
         # Don't silently ignore the users nameserver configuration.
         assertion =  hasLocalResolver -> cfg.nameservers == null;
-        message = "Can't specify nameservers when Bind or Dnsmasq local resolver is enabled";
+        message = "Can't specify networking.nameservers when Bind or Dnsmasq localResolver is enabled";
       }
     ];
 
