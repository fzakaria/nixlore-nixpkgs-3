From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-staging: fix desktop file exec conflict
Date: Thu, 17 Dec 2026 14:03:18 +0000
Message-ID: <603780.patch.1612ad3fbc81@nixpkgs.nixlore.dev>
In-Reply-To: <603780@nixpkgs.nixlore.dev>
References: <603780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603780/commits/1612ad3fbc81ea8e778c72df6e85892f2011d7bb
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid dosbox-staging conflicting with vanilla dosbox if a user has
both installed, we already create a dosbox-staging executable.  However,
if a user has both installed, the desktop file for dosbox-staging will
run the vanilla dosbox executable.  Avoid that by correcting the
executable name to point to the explicit staging version of the package.

Fixes #312101
---
 pkgs/by-name/do/dosbox-staging/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index 9fe868545a09..3477a2f5a99a 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -97,6 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/bin/dosbox $out/bin/dosbox-staging
     makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
 
+    substituteInPlace \
+        $out/share/applications/org.dosbox-staging.dosbox-staging.desktop \
+        --replace-fail $'\nExec=dosbox\n' $'\nExec=dosbox-staging\n'
+
     pushd $man/share/man/man1/
     ln -s dosbox.1.gz dosbox-staging.1.gz
     popd
