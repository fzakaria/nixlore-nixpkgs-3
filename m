From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] visualvm: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:06:48 +0000
Message-ID: <605557.patch.94d6f5f8acab@nixpkgs.nixlore.dev>
In-Reply-To: <605557@nixpkgs.nixlore.dev>
References: <605557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605557/commits/94d6f5f8acab6bb88e6b2042e506bd0deb572f0f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/vi/visualvm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/visualvm/package.nix b/pkgs/by-name/vi/visualvm/package.nix
index 9c6bf9cdcccb..272c9231e746 100644
--- a/pkgs/by-name/vi/visualvm/package.nix
+++ b/pkgs/by-name/vi/visualvm/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  bashNonInteractive,
   jdk,
 }:
 
@@ -30,11 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
   ];
 
+  # Shebangs of bin/visualvm and platform/lib/nbexec
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
