From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix PepperFlash in Chromium
Date: Sun, 31 Jan 2016 09:45:19 +0000
Message-ID: <12713.patch.594dd923eea2@nixpkgs.nixlore.dev>
In-Reply-To: <12713@nixpkgs.nixlore.dev>
References: <12713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12713/commits/594dd923eea2deaa95973c55b76aa4584f4d4f3d
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
index dda976905610..9507383f4fc6 100644
--- a/pkgs/applications/networking/browsers/chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/chromium/plugins.nix
@@ -92,7 +92,7 @@ let
 
       ${mkPluginInfo {
         output = "flash";
-        allowedVars = [ "flash" "flashVersion" ];
+        allowedVars = [ "flashVersion" "flash" ];
         flags = [
           "--ppapi-flash-path=$flash/lib/libpepflashplayer.so"
           "--ppapi-flash-version=$flashVersion"
