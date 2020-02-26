From: =?utf-8?q?Christian_L=C3=BCtke-Stetzkamp?= <christian@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: Add metadata from lutris-unwrapped also to lutris
Date: Wed, 26 Feb 2020 11:25:34 +0000
Message-ID: <81107.patch.b737ddbac4ba@nixpkgs.nixlore.dev>
In-Reply-To: <81107@nixpkgs.nixlore.dev>
References: <81107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81107/commits/b737ddbac4ba5da3dddd19748857ba54cb46627a
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and lutris-free, so that they can be found by repology.

Closes #72921
---
 pkgs/applications/misc/lutris/chrootenv.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
index a3a5d0ce751a..f84bac5b48a3 100644
--- a/pkgs/applications/misc/lutris/chrootenv.nix
+++ b/pkgs/applications/misc/lutris/chrootenv.nix
@@ -12,7 +12,7 @@ let
   ];
 
 in buildFHSUserEnv {
-  name = "lutris";
+  name = "lutris-${lutris-unwrapped.version}";
 
   runScript = "lutris";
 
@@ -113,5 +113,13 @@ in buildFHSUserEnv {
     mkdir -p $out/share
     ln -sf ${lutris-unwrapped}/share/applications $out/share
     ln -sf ${lutris-unwrapped}/share/icons $out/share
+    ln -s $out/bin/lutris-${lutris-unwrapped.version} $out/bin/lutris
   '';
+
+  meta = with lutris-unwrapped.meta; {
+    homepage = homepage;
+    description = description;
+    license = license;
+    maintainers = maintainers;
+  };
 }
