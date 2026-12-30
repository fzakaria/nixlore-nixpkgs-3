From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] pyradio: fix missing man pages
Date: Wed, 30 Dec 2026 12:30:00 +0000
Message-ID: <609411.patch.f5c8fcfe617e@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/f5c8fcfe617e0fd8c1195f9344b43e527a80f1ae
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/py/pyradio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
index 04b3419a2418..1d1d5f8f889d 100644
--- a/pkgs/by-name/py/pyradio/package.nix
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   postInstall = ''
-    installManPage *.1
+    installManPage docs/*.1
 
     install -Dm644 $src/devel/pyradio.desktop \
       "$out/share/applications/pyradio.desktop"
