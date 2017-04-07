From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-generic-builder: Expose haskell and system build inputs.
Date: Fri, 07 Apr 2017 14:17:31 +0000
Message-ID: <24710.patch.b34180b71fca@nixpkgs.nixlore.dev>
In-Reply-To: <24710@nixpkgs.nixlore.dev>
References: <24710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24710/commits/b34180b71fcaeabb5f7b5fffb98a899ac5b6dffb
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to build envs for building haskell packages that are
more complicated than the default env currently exported, e.g. a
single composite env that can be used to build multiple packages.
---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index d39e1bacd71d..0d392ca649ad 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -316,7 +316,7 @@ stdenv.mkDerivation ({
 
   passthru = passthru // {
 
-    inherit pname version;
+    inherit pname version haskellBuildInputs systemBuildInputs;
 
     isHaskellLibrary = hasActiveLibrary;
 
