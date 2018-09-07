From: "Nikita Voloboev" <nikita.voloboev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] watchexec: fix errors
Date: Fri, 07 Sep 2018 12:31:45 +0000
Message-ID: <46313.patch.625643b13584@nixpkgs.nixlore.dev>
In-Reply-To: <46313@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313/commits/625643b13584cf152a8061edbd7382c6bdf97e0c
X-GitHub-Login: nikivdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/watchexec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/watchexec/default.nix b/pkgs/tools/misc/watchexec/default.nix
index 643b954a24b5..b20432baf0e2 100644
--- a/pkgs/tools/misc/watchexec/default.nix
+++ b/pkgs/tools/misc/watchexec/default.nix
@@ -7,7 +7,7 @@ buildRustPackage rec {
   version = "1.9.0";
   buildInputs = stdenv.lib.optional stdenv.isDarwin [ CoreServices ];
 
-  preConfigure = ''
+  preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
     export NIX_LDFLAGS="-F${CoreFoundation}/Library/Frameworks -framework CoreFoundation $NIX_LDFLAGS"
   '';
 
