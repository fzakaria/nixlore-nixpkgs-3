From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.updateName: use a different mechanism
Date: Tue, 11 Aug 2015 16:33:44 +0000
Message-ID: <9203.patch.6e9d439ae387@nixpkgs.nixlore.dev>
In-Reply-To: <9203@nixpkgs.nixlore.dev>
References: <9203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9203/commits/6e9d439ae387516a1a4e1f77a90bc3b41248a8c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it slightly confusing that the paths of packages like
bashInteractive didn't reflect the name seen by nix-env.
I really prefer to keep these names equal.

Now `appendToName` changes also the name-part in $out and drv paths.
Name changes will cause a rebuild now, but it's a custom to use it for
differently configured variants, i.e. the rebuild would happen anyway.
---
 lib/meta.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 44e3cc011f18..efd000e5f4ed 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -28,7 +28,8 @@ rec {
      Example:
        updateName (oldName: oldName + "-experimental") somePkg
   */
-  updateName = updater: drv: drv // {name = updater (drv.name);};
+  updateName = updater: drv: drv.overrideDerivation
+    (args: {name = updater args.name;});
 
 
   /* Append a suffix to the name of a package (before the version
