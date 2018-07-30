From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Increase build timout to two days
Date: Mon, 30 Jul 2018 10:35:01 +0000
Message-ID: <44225.patch.7679891e2b41@nixpkgs.nixlore.dev>
In-Reply-To: <44225@nixpkgs.nixlore.dev>
References: <44225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44225/commits/7679891e2b41f13cfcb3692e9e26d5f9cfa4edb2
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/browser.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index cca26b541240..f31ff05a42bb 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -51,6 +51,6 @@ mkChromiumDerivation (base: rec {
     license = licenses.bsd3;
     platforms = platforms.linux;
     hydraPlatforms = if channel == "stable" then ["aarch64-linux" "x86_64-linux"] else [];
-    timeout = 86400; # 24 hours
+    timeout = 172800; # 48 hours
   };
 })
