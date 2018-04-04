From: "Kim Burgess" <kim@acaprojects.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] x11: remove unused compose expression
Date: Wed, 04 Apr 2018 09:22:42 +0000
Message-ID: <38422.patch.107fc2f71828@nixpkgs.nixlore.dev>
In-Reply-To: <38422@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422/commits/107fc2f71828573b259eeb2e815100faa9bc8efb
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 216c731a530c..71eab409c678 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -3,7 +3,7 @@
 let
   inherit (args) stdenv makeWrapper;
   inherit (stdenv) lib isDarwin;
-  inherit (lib) overrideDerivation compose;
+  inherit (lib) overrideDerivation;
 
   setMalloc0ReturnsNullCrossCompiling = ''
     if test -n "$crossConfig"; then
