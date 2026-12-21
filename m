From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] abracadabra: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:05 +0000
Message-ID: <605516.patch.5a2bc55faa3a@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/5a2bc55faa3a209e83eef6fca1e728844d461e97
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ab/abracadabra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ab/abracadabra/package.nix b/pkgs/by-name/ab/abracadabra/package.nix
index ce208ece0990..349d6e0e09c8 100644
--- a/pkgs/by-name/ab/abracadabra/package.nix
+++ b/pkgs/by-name/ab/abracadabra/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wc2DuBUnD5AWjDUez2ZlgnJ4Kh2kizoJyW0evV3Iics=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
