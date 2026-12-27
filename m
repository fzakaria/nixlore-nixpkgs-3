From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.armsx2: init at 3.0.4
Date: Sun, 27 Dec 2026 13:07:04 +0000
Message-ID: <604965.r6521439566@nixpkgs.nixlore.dev>
In-Reply-To: <604965@nixpkgs.nixlore.dev>
References: <604965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604965#pullrequestreview-6521439566
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff with some suggested changes. The shaderc one is important: the core loads it with dlopen and can't find it in this build, and upstream says that gives a black screen. It doesn't fail during the build, so it is easy to miss.

The patches one is just cleanup: the build tries to download patches.zip, which always fails in the sandbox with only a warning. They are optional, and users can still put patches.zip in RetroArch's system folder (`pcsx2/resources`).

The updateScript is needed because the default one would change the version to `0-unstable-...`.

Did you run a game with this exact build? If it worked, do you have shaderc in your library path?

Suggested changes (diff)
```diff
diff --git a/pkgs/by-name/li/libretroPackages/cores/armsx2.nix b/pkgs/by-name/li/libretroPackages/cores/armsx2.nix
index 714bbbe5d008..f538ab6bfe79 100644
--- a/pkgs/by-name/li/libretroPackages/cores/armsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/armsx2.nix
@@ -5,6 +5,7 @@
   mkLibretroCore,
   pkg-config,
   ninja,
+  nix-update-script,
   llvmPackages,
   curl,
   dbus,
@@ -79,14 +80,29 @@
     (lib.cmakeBool "CMAKE_DISABLE_PRECOMPILE_HEADERS" true)
     (lib.cmakeBool "PACKAGE_MODE" true)
     (lib.cmakeFeature "ARMSX2_VERSION" finalAttrs.version)
+    # Tries to download patches.zip during the build
+    (lib.cmakeBool "ARMSX2_EMBED_PATCHES" false)
   ];
 
   postBuild = "cd bin";
 
+  # shaderc is loaded with dlopen
+  postFixup = ''
+    patchelf --add-rpath ${lib.getLib shaderc}/lib $out/lib/retroarch/cores/armsx2_libretro.so
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex"
+      "^([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "ARMSX2 PlayStation 2 emulator libretro core";
     homepage = "https://github.com/ARMSX2/ARMSX2";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     platforms = [ "aarch64-linux" ];
   };
 })
```
