From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] x16: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:00:31 +0000
Message-ID: <605555.patch.2568f69f633b@nixpkgs.nixlore.dev>
In-Reply-To: <605555@nixpkgs.nixlore.dev>
References: <605555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605555/commits/2568f69f633b768dec2d18faee8f5dc4f1db356a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/x1/x16/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
index ce220b559bd4..c6e62f3d2db3 100644
--- a/pkgs/by-name/x1/x16/package.nix
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -30,11 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL2
     zlib
   ];
 
+  makeFlags = [ "SDL2CONFIG=${lib.getExe' (lib.getDev SDL2) "sdl2-config"}" ];
+
   installPhase = ''
     runHook preInstall
 
