From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.blackfire: add missing session dependency
Date: Sat, 02 Jan 2027 06:41:00 +0000
Message-ID: <610453.patch.99b5544d0eef@nixpkgs.nixlore.dev>
In-Reply-To: <610453@nixpkgs.nixlore.dev>
References: <610453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610453/commits/99b5544d0eef3e8870b3a916bbf2190913a66654
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackfire/php-probe.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index e3415e70f31d..b7c056a8f3c3 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -93,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
   ];
 
+  internalDeps = [ php.extensions.session ];
+
   sourceRoot = ".";
 
   dontUnpack = true;
