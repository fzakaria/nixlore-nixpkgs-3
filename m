From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmsm.app: compile in gnu89 mode
Date: Thu, 28 Sep 2017 22:10:49 +0000
Message-ID: <29909.patch.7ea5672e85ff@nixpkgs.nixlore.dev>
In-Reply-To: <29909@nixpkgs.nixlore.dev>
References: <29909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29909/commits/7ea5672e85ff4a1535857cfaf27d8ed08c0b7dd2
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it expects `inline` to expose a symbol, which hasn't been the case since
C99, breaking linking.
---
 .../window-managers/windowmaker/dockapps/wmsm.app.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/wmsm.app.nix b/pkgs/applications/window-managers/windowmaker/dockapps/wmsm.app.nix
index e211abe0ea54..cf9a19c12d23 100644
--- a/pkgs/applications/window-managers/windowmaker/dockapps/wmsm.app.nix
+++ b/pkgs/applications/window-managers/windowmaker/dockapps/wmsm.app.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation {
 
   postUnpack = "sourceRoot=\${sourceRoot}/wmsm";
 
+  NIX_CFLAGS_COMPILE = "-std=gnu89";
+
   installPhase = ''
     substituteInPlace Makefile --replace "PREFIX	= /usr/X11R6/bin" "" --replace "/usr/bin/install" "install"
     mkdir -pv $out/bin;
