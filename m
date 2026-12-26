From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnircm: init at 1.1.1
Date: Sat, 26 Dec 2026 20:58:29 +0000
Message-ID: <607113.r6517037072@nixpkgs.nixlore.dev>
In-Reply-To: <607113@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113#pullrequestreview-6517037072
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226205829.g7dTgPDkVU4NMI7hKqcFRwxNKv7IAoTXg0k0FjsU8OU@z>

Please apply this patch. Also please split your maintainer change into its own commit. 

``` diff
diff --git a/pkgs/by-name/om/omnircm/70-switch.rules b/pkgs/by-name/om/omnircm/70-switch.rules
deleted file mode 100644
index d2bf352b71ab..000000000000
--- a/pkgs/by-name/om/omnircm/70-switch.rules
+++ /dev/null
@@ -1 +0,0 @@
-SUBSYSTEMS=="usb", ATTRS{manufacturer}=="NVIDIA Corp.", ATTRS{product}=="APX", MODE="0666"
diff --git a/pkgs/by-name/om/omnircm/package.nix b/pkgs/by-name/om/omnircm/package.nix
index 61bea33c48c4..d1bfb6a4a5b9 100644
--- a/pkgs/by-name/om/omnircm/package.nix
+++ b/pkgs/by-name/om/omnircm/package.nix
@@ -1,12 +1,15 @@
 {
   lib,
   fetchFromGitHub,
-  makeDesktopItem,
-  copyDesktopItems,
   buildDotnetModule,
+  copyDesktopItems,
   dotnetCorePackages,
+  imagemagick,
+  libGL,
   libusb1,
+  makeDesktopItem,
   nix-update-script,
+  udevCheckHook,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -23,43 +26,71 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-u3xeBibPUTepAl3SZpuSI2s4y8pU60zlMCO5p7FHzMQ=";
   };
 
-  projectFile = "./OmniRCM.csproj";
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
-  nugetDeps = ./deps.json;
+  postPatch = ''
+    substituteInPlace MainWindow.axaml.cs \
+      --replace-fail '_ = CheckForUpdateAsync();' ""
+    substituteInPlace AutostartManager.cs \
+      --replace-fail 'Exec=\"{Environment.ProcessPath}\"' 'Exec=OmniRCM'
+    substituteInPlace rcm/DesktopLauncherInstaller.cs \
+      --replace-fail 'Exec=\"{exe}\"' 'Exec=OmniRCM'
+  '';
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+  ];
+
   runtimeDeps = [
+    libGL
     libusb1
   ];
 
-  executables = [ "OmniRCM" ];
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  projectFile = "OmniRCM.csproj";
+  nugetDeps = ./deps.json;
 
-  passthru.updateScript = nix-update-script { };
+  executables = [ "OmniRCM" ];
 
   postInstall = ''
-    install -Dm644 ${./70-switch.rules} $out/lib/udev/rules.d/70-switch.rules
+    mkdir -p $out/lib/udev/rules.d $out/share/icons/hicolor/512x512/apps
+    echo 'SUBSYSTEMS=="usb", ATTRS{manufacturer}=="NVIDIA Corp.", ATTRS{product}=="APX", MODE="0666"' \
+      > $out/lib/udev/rules.d/70-switch.rules
+    magick Assets/icon.png -resize 512x512 $out/share/icons/hicolor/512x512/apps/omnircm.png
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   desktopItems = [
     (makeDesktopItem {
-      name = "OmniRCM";
+      name = "omnircm";
       exec = "OmniRCM";
       desktopName = "OmniRCM";
-      genericName = "A payload injector for the Nintendo Switch that aims to cover all user platforms.";
-      icon = "${finalAttrs.src}/Assets/icon.png";
+      comment = "Nintendo Switch RCM payload injector";
+      icon = "omnircm";
+      categories = [ "Utility" ];
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Payload injector for the Nintendo Switch that aims to cover all user platforms.";
-    homepage = "https://github.com/DefenderOfHyrule/OmniRCM/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3;
+    description = "Payload injector for the Nintendo Switch";
+    homepage = "https://github.com/DefenderOfHyrule/OmniRCM";
+    changelog = "https://github.com/DefenderOfHyrule/OmniRCM/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ hypnoticocelot ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
     ];
     mainProgram = "OmniRCM";
-    maintainers = with lib.maintainers; [ hypnoticocelot ];
   };
 })
```
