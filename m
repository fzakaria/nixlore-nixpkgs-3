From: "Nicolas Schneider" <nioncode+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] p4v: patch the interpreter for all binaries, not just p4merge.bin
Date: Mon, 12 Mar 2018 22:26:58 +0000
Message-ID: <36884.patch.7d767d3ac3c3@nixpkgs.nixlore.dev>
In-Reply-To: <36884@nixpkgs.nixlore.dev>
References: <36884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36884/commits/7d767d3ac3c3821cf7e1b799a88477b7c59557e8
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/p4v/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
index f86362c94d5b..85eb3a2ab4fe 100644
--- a/pkgs/applications/version-management/p4v/default.nix
+++ b/pkgs/applications/version-management/p4v/default.nix
@@ -28,9 +28,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/lib/p4v
     cp -r lib/p4v/P4VResources $out/lib/p4v
 
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/p4merge.bin
-
     for f in $out/bin/*.bin ; do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f
+
       wrapProgram $f \
         --suffix LD_LIBRARY_PATH : ${ldLibraryPath} \
         --suffix QT_XKB_CONFIG_ROOT : ${xkeyboard_config}/share/X11/xkb \
