From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] gnet: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:12 +0000
Message-ID: <605490.patch.f458d81e4318@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/f458d81e43180303a10acab4636ac9cf50ed742d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnet/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnet/package.nix b/pkgs/by-name/gn/gnet/package.nix
index 55eba24e975a..941cc77e3b8b 100644
--- a/pkgs/by-name/gn/gnet/package.nix
+++ b/pkgs/by-name/gn/gnet/package.nix
@@ -21,14 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-B2H8s1JWNrvVR8qn6UFfAaCXQd0zEpNaLUPET99Ex7M=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoconf
     automake
+    libtool
   ];
   buildInputs = [
     glib
-    libtool
   ];
 
   preConfigure = "./autogen.sh";
