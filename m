From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] haskell-ShellCheck build has been fixed upstream.
Date: Fri, 27 Mar 2015 20:06:23 +0000
Message-ID: <7037.patch.d405c97251be@nixpkgs.nixlore.dev>
In-Reply-To: <7037@nixpkgs.nixlore.dev>
References: <7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7037/commits/d405c97251be34d318550c97ad24f1f36153ee59
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index d4b9f8459a28..f0303c00490c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -269,9 +269,6 @@ self: super: {
   cmdlib = markBroken super.cmdlib;
   laborantin-hs = dontDistribute super.laborantin-hs;
 
-  # https://github.com/koalaman/shellcheck/issues/352
-  ShellCheck = markBroken super.ShellCheck;
-
   # https://github.com/cartazio/arithmoi/issues/1
   arithmoi = markBroken super.arithmoi;
   constructible = dontDistribute super.constructible;
