From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] UE4Demos: fixed broken demos.
Date: Sun, 14 Sep 2014 18:03:36 +0000
Message-ID: <4082.patch.9bc3950abe4f@nixpkgs.nixlore.dev>
In-Reply-To: <4082@nixpkgs.nixlore.dev>
References: <4082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4082/commits/9bc3950abe4f8ace2b12dc42ce0719179f4200cf
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue4demos/default.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/ue4demos/default.nix b/pkgs/games/ue4demos/default.nix
index e17d5fa3be88..c7439a9269fc 100644
--- a/pkgs/games/ue4demos/default.nix
+++ b/pkgs/games/ue4demos/default.nix
@@ -10,8 +10,8 @@ let
 
       buildInputs = [ unzip patchelf ];
 
-      rtdep = stdenv.lib.makeLibraryPath
-        [ xlibs.libXxf86vm openal ]
+      rtdeps = stdenv.lib.makeLibraryPath
+        [ xlibs.libXxf86vm xlibs.libXext openal ]
         + ":" + stdenv.lib.makeSearchPath "lib64" [ stdenv.gcc.gcc ];
 
       buildCommand =
@@ -21,14 +21,24 @@ let
         unzip $src
 
         interpreter=$(echo ${stdenv.glibc}/lib/ld-linux*.so.2)
-        # Executables are buried under a varied across demos paths,
-        # and may have a space char in their names.
         binary=$(find . -executable -type f)
         patchelf \
           --set-interpreter $interpreter \
-          --set-rpath ${rtdep} \
+          --set-rpath ${rtdeps} \
           "$binary"
 
+        # Workaround on
+        # LogLinuxPlatformFile:Warning: open('/nix/store/hash-ue4demos-demo/demo/demo/Saved/Config/CleanSourceConfigs/Engine.ini', Flags=0x00080241) failed: errno=2 (No such file or directory)
+        # for Vehicle, Shooter and Strategy games.
+        ls | grep ' ' && $(
+          haxname=$(ls | grep ' ' | sed 's/ //g'); \
+          haxpath=$(ls | grep ' ')/$haxname/Saved; \
+          mkdir -p "$haxpath"/Config/CleanSourceConfigs; \
+          ln -s /dev/null "$haxpath"/Config/CleanSourceConfigs/Engine.ini; \
+          mkdir -p "$haxpath"/Logs; \
+          ln -s /dev/null "$haxpath"/Logs/$haxname.log)
+
+        # Executables are buried under a varied paths across demos.
         mkdir bin
         cd bin
         ln -s "$out/$binary" $(basename "$out/$binary")
