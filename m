From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] wezterm.services.default: init
Date: Wed, 09 Dec 2026 10:45:50 +0000
Message-ID: <599780.patch.f3a82f1bccbf@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/f3a82f1bccbf5d7072496b2bd89daad1adf92503
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/service.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/service.nix b/pkgs/by-name/we/wezterm/service.nix
index 855803736071..45f66853793f 100644
--- a/pkgs/by-name/we/wezterm/service.nix
+++ b/pkgs/by-name/we/wezterm/service.nix
@@ -27,7 +27,6 @@ in
   config = {
     process.argv = [
       (getExe' package "wezterm-mux-server")
-      "--foreground"
     ];
   }
   // lib.optionalAttrs (options ? systemd) {
@@ -38,7 +37,6 @@ in
       unitConfig.Documentation = "https://wezterm.org/multiplexing.html";
       serviceConfig = {
         DynamicUser = true;
-        ExecStart = "${getExe' package "wezterm-mux-server"} --foreground";
         Restart = "on-failure";
         RestartSec = 5;
       };
