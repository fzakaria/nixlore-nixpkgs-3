From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libghostty-vt: fix darwin build & add stepbrobd as a maintainer
Date: Wed, 23 Dec 2026 10:40:06 +0000
Message-ID: <606347.patch.dca0e8d5f43c@nixpkgs.nixlore.dev>
In-Reply-To: <606347@nixpkgs.nixlore.dev>
References: <606347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606347/commits/dca0e8d5f43c9eb8a2f87f499fb0142310d64ac8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libghostty-vt/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index b9e4544d4505..fe6d9d2acbf4 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -59,6 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /bin/ln ln
     substituteInPlace pkg/apple-sdk/native_link.zig \
       --replace-fail /usr/bin/xcrun xcrun
+    substituteInPlace src/build/libsystem_override.sh \
+      --replace-fail /usr/bin/ "" \
+      --replace-fail /bin/chmod chmod \
+      --replace-fail /bin/cp cp \
+      --replace-fail /bin/mkdir mkdir \
+      --replace-fail /bin/rm rm
   '';
 
   dontSetZigDefaultFlags = true;
@@ -127,7 +133,10 @@ stdenv.mkDerivation (finalAttrs: {
       "libghostty-vt"
       "libghostty-vt-static"
     ];
-    maintainers = with lib.maintainers; [ domenkozar ];
+    maintainers = with lib.maintainers; [
+      domenkozar
+      stepbrobd
+    ];
     platforms = zig_0_17.meta.platforms;
   };
 })
