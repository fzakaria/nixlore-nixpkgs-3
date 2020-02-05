From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx: add support for modules with custom configureFlags
Date: Wed, 05 Feb 2020 18:05:26 +0000
Message-ID: <79287.patch.3a072f6aa813@nixpkgs.nixlore.dev>
In-Reply-To: <79287@nixpkgs.nixlore.dev>
References: <79287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79287/commits/3a072f6aa813929578d24a61b05a36f6d122963e
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and modules that depend on cmake
---
 pkgs/servers/http/nginx/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 6ec5b0a78510..5815645b316a 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -96,7 +96,10 @@ stdenv.mkDerivation {
     ++ optional (gd != null) "--with-http_image_filter_module"
     ++ optional (with stdenv.hostPlatform; isLinux || isFreeBSD) "--with-file-aio"
     ++ configureFlags
-    ++ map (mod: "--add-module=${mod.src}") modules;
+    ++ map (mod: if !(mod ? configureFlags) then "--add-module=${mod.src}" else mod.configureFlags) modules;
+
+  # for modules that depend on cmake
+  dontUseCmakeConfigure = true;
 
   NIX_CFLAGS_COMPILE = toString ([
     "-I${libxml2.dev}/include/libxml2"
