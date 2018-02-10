From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/55] lib strings: add helper functions
Date: Sat, 10 Feb 2018 22:15:16 +0000
Message-ID: <34823.patch.29a0cfaa155f@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/29a0cfaa155f8e9ee69f23f5fd92420c17d25d7c
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index c88085f90649..5f84c1fe432f 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -587,7 +587,7 @@ rec {
   /* Adds an integer to a list modulo a value (used for adding an integer to an
      IP)
   */
-  addToIPorMAC = list: i: mod:
+  addToIPorMAC = mod: list: i:
     let
       normalize = list:
         let
@@ -601,4 +601,7 @@ rec {
           else normalize nextstep;
     in
       normalize ((lib.init list) ++ [ ((lib.last list) + i) ]);
+  addToIPv4 = addToIPorMAC 256;
+  addToIPv6 = addToIPorMAC 65536;
+  addToMAC  = addToIPorMAC 256;
 }
