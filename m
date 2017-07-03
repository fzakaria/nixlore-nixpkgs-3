From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Include darwin in isUnix
Date: Mon, 03 Jul 2017 12:34:33 +0000
Message-ID: <27089.patch.bb3c8a164c03@nixpkgs.nixlore.dev>
In-Reply-To: <27089@nixpkgs.nixlore.dev>
References: <27089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27089/commits/bb3c8a164c037a5c5697bb411c5b965c7e01d1a7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ec71592d1190..8228705272e7 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -15,7 +15,7 @@ rec {
     LittleEndian = { cpu = { significantByte = significantBytes.littleEndian; }; };
 
     BSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
-    Unix         = [ BSD Linux SunOS Hurd Cygwin ];
+    Unix         = [ BSD Darwin Linux SunOS Hurd Cygwin ];
 
     Darwin       = { kernel = kernels.darwin; };
     Linux        = { kernel = kernels.linux; };
