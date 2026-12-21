From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mathmod: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:39:56 +0000
Message-ID: <605502.patch.c1e28813c759@nixpkgs.nixlore.dev>
In-Reply-To: <605502@nixpkgs.nixlore.dev>
References: <605502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605502/commits/c1e28813c75973785db3859ef67e91463d781ef9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/mathmod/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mathmod/package.nix b/pkgs/by-name/ma/mathmod/package.nix
index c510af6eb67b..5ac0706b61d9 100644
--- a/pkgs/by-name/ma/mathmod/package.nix
+++ b/pkgs/by-name/ma/mathmod/package.nix
@@ -39,11 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "@out@" "$out"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = with libsForQt5; [
     qmake
     wrapQtAppsHook
   ];
 
+  buildInputs = [ libsForQt5.qtbase ];
+
   meta = {
     changelog = "https://github.com/parisolab/mathmod/releases/tag/${finalAttrs.version}";
     description = "Mathematical modelling software";
