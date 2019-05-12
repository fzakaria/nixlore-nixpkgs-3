From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nvidia_x11: partial revert of 0f9672d28d85c6d6c7112fe792cf506b3ed66aba
Date: Sun, 12 May 2019 15:16:31 +0000
Message-ID: <61378.patch.160e471e977a@nixpkgs.nixlore.dev>
In-Reply-To: <61378@nixpkgs.nixlore.dev>
References: <61378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61378/commits/160e471e977aa77d9b35e559fa34a64c18651bb6
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only long-lived branches should be backported to release branches.
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index ed71f27bdcc8..6cf9f9f24820 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -19,12 +19,7 @@ rec {
   stable = if stdenv.hostPlatform.system == "x86_64-linux" then stable_418 else legacy_390;
 
   # No active beta right now
-  beta = generic {
-    version = "430.09";
-    sha256_64bit = "0k59ahljya286ararncf3mc7sfgsw82vnrszczqicpysn3qfar95";
-    settingsSha256 = "082v0xmz83sf4wdvcb2zawddy5vh3pbwjz0fda1rayc7fdadni05";
-    persistencedSha256 = "028vs23mnb345sxjxqqmln9pwq8n6cc6dhfzq4hj21ghc6l6fg54";
-  };
+  beta = stable;
 
   stable_418 = generic {
     version = "418.74";
