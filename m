From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gyre-fonts: 2.501 -> 2.609
Date: Wed, 23 Dec 2026 19:13:37 +0000
Message-ID: <606582.patch.8cbc8320682b@nixpkgs.nixlore.dev>
In-Reply-To: <606582@nixpkgs.nixlore.dev>
References: <606582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606582/commits/8cbc8320682bd91124f30363200fc309d689582f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/gy/gyre-fonts/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index 7e0710ae9566..6c3d8b40e5cd 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -6,13 +6,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gyre-fonts";
-  version = "2.501";
+  version = "2.609";
 
   src = fetchzip {
-    url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg${
+    url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tex_gyre-otf-${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }otf.zip";
-    hash = "sha256-mRPI/rDsx1vDVItG7h29I7VNPYqgSPqChXS6/gVgfNc=";
+    }-31_03_2026.zip";
+    stripRoot = false;
+    hash = "sha256-HptoQLWzzxinHL2DbO8dPealzCB/nvfCsXI9GXKKZso=";
   };
 
   installPhase = ''
