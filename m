From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: update Steam instructions to use steam-run-native package
Date: Thu, 04 Jul 2019 20:33:53 +0000
Message-ID: <64315.patch.023489f6232d@nixpkgs.nixlore.dev>
In-Reply-To: <64315@nixpkgs.nixlore.dev>
References: <64315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64315/commits/023489f6232d7ca5816c3b1063f9ed3539f18fdd
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.steam-run-native is defined as exactly the expression that
these instructions tell you to write, so the instruction is no
longer necessary since we can just tell you to use that.
---
 doc/builders/packages/steam.section.md | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/doc/builders/packages/steam.section.md b/doc/builders/packages/steam.section.md
index d7bb6e69d7d9..0cfc1a2c2458 100644
--- a/doc/builders/packages/steam.section.md
+++ b/doc/builders/packages/steam.section.md
@@ -56,16 +56,7 @@ Use `programs.steam.enable = true;` if you want to add steam to systemPackages a
 
 ## steam-run {#sec-steam-run}
 
-The FHS-compatible chroot used for steam can also be used to run other linux games that expect a FHS environment. To do it, add
-
-```nix
-pkgs.steam.override ({
-  nativeOnly = true;
-  newStdcpp = true;
-}).run
-```
-
-to your configuration, rebuild, and run the game with
+The FHS-compatible chroot used for Steam can also be used to run other Linux games that expect a FHS environment. To use it, install the `steam-run-native` package and run the game with
 
 ```
 steam-run ./foo
