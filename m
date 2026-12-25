From: "HypnoticOcelot" <57046530+RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnircm: init at 1.1.1
Date: Fri, 25 Dec 2026 03:03:52 +0000
Message-ID: <607113.patch.25f56d99a58b@nixpkgs.nixlore.dev>
In-Reply-To: <607113@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113/commits/25f56d99a58bb0bda078365a4ee39b9972361a2a
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |   5 +
 pkgs/by-name/om/omnircm/70-switch.rules |   1 +
 pkgs/by-name/om/omnircm/deps.json       | 142 ++++++++++++++++++++++++
 pkgs/by-name/om/omnircm/package.nix     |  71 ++++++++++++
 4 files changed, 219 insertions(+)
 create mode 100644 pkgs/by-name/om/omnircm/70-switch.rules
 create mode 100644 pkgs/by-name/om/omnircm/deps.json
 create mode 100644 pkgs/by-name/om/omnircm/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..921408a586ad 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12172,6 +12172,11 @@
     github = "hxtmdev";
     githubId = 7771007;
   };
+  hypnoticocelot = {
+    name = "HypnoticOcelot";
+    github = "RealHypnoticOcelot";
+    githubId = 57046530;
+  };
   hythera = {
     name = "Hythera";
     github = "Hythera";
diff --git a/pkgs/by-name/om/omnircm/70-switch.rules b/pkgs/by-name/om/omnircm/70-switch.rules
new file mode 100644
index 000000000000..d2bf352b71ab
--- /dev/null
+++ b/pkgs/by-name/om/omnircm/70-switch.rules
@@ -0,0 +1 @@
+SUBSYSTEMS=="usb", ATTRS{manufacturer}=="NVIDIA Corp.", ATTRS{product}=="APX", MODE="0666"
diff --git a/pkgs/by-name/om/omnircm/deps.json b/pkgs/by-name/om/omnircm/deps.json
new file mode 100644
index 000000000000..d98fe08653e5
--- /dev/null
+++ b/pkgs/by-name/om/omnircm/deps.json
@@ -0,0 +1,142 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "11.2.7",
+    "hash": "sha256-WXMsXV1xRvgDcLcEvxUCK9hOXOhYKzizOuJw0fyDz6U="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.22045.20230930",
+    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.31",
+    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "11.2.7",
+    "hash": "sha256-xTG0LUEgI+gs+nwSyijAZ8pLR6u1PkAcBRWLC4LAwZ4="
+  },
+  {
+    "pname": "Avalonia.Controls.DataGrid",
+    "version": "11.2.7",
+    "hash": "sha256-hxi7u+d/CkqBqHkJo0hbSnHYM9CLTmd3G4Z5gJQtKR4="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "11.2.7",
+    "hash": "sha256-j9o9OuaNhOKrkUfY5I2kp8N+aDP/xcTD2Es48o64INs="
+  },
+  {
+    "pname": "Avalonia.Diagnostics",
+    "version": "11.2.7",
+    "hash": "sha256-zCT+HFN2z9TFFuzfMD0Bw3D6UgW5Kp2OZsAf733+jP0="
+  },
+  {
+    "pname": "Avalonia.Fonts.Inter",
+    "version": "11.2.7",
+    "hash": "sha256-HJPHFEHUmvuAl4oeC0U+RGKt55qg7wdYooFVZm/rmTc="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "11.2.7",
+    "hash": "sha256-on2Fwm37hV2duC2kYbDfIo5SdBqJM61YSI7wtQrmFvM="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "11.2.7",
+    "hash": "sha256-82QIEiB50Quk4paFWpkMArKf7TBtgy4BhywS57tUB7c="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.2.7",
+    "hash": "sha256-Kry9PxzsqZeQKEFOFWme2m2O+aVYuC4ixJ12n9TmOzA="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "11.2.7",
+    "hash": "sha256-RUb31FfQJKWWv1vYlfcly4s0mfips7/6YVu1M9PSFdk="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "11.2.7",
+    "hash": "sha256-QL2i0X/E2cz2xeUfQb2ISifg5a4c0sXDVbBhq9DVq2c="
+  },
+  {
+    "pname": "Avalonia.Themes.Simple",
+    "version": "11.2.7",
+    "hash": "sha256-2RcyFgnX1jVKZ0jcZ9ae2Ml15I2fBRAFhtJOo0m1FNE="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "11.2.7",
+    "hash": "sha256-pOBcMcGE3XFrdikgh4XwVB8WbK+1rgNUbOpjJ11sVGc="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "11.2.7",
+    "hash": "sha256-5yadbNSkrHrjFBrEY3uCjF9yERZqK5peh7PIAx9E3HU="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.3",
+    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "7.3.0.3",
+    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "7.3.0.3",
+    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "7.3.0.3",
+    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "7.3.0.3",
+    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.0",
+    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "2.88.9",
+    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "2.88.9",
+    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.20.0",
+    "hash": "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw="
+  }
+]
diff --git a/pkgs/by-name/om/omnircm/package.nix b/pkgs/by-name/om/omnircm/package.nix
new file mode 100644
index 000000000000..cd2b91ec03b5
--- /dev/null
+++ b/pkgs/by-name/om/omnircm/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  buildDotnetModule,
+  dotnetCorePackages,
+  libusb1,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "omnircm";
+  version = "1.1.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "DefenderOfHyrule";
+    repo = "OmniRCM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u3xeBibPUTepAl3SZpuSI2s4y8pU60zlMCO5p7FHzMQ=";
+  };
+
+  projectFile = "./OmniRCM.csproj";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  nugetDeps = ./deps.json;
+  runtimeDeps = [
+    libusb1
+  ];
+
+  executables = [ "OmniRCM" ];
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  passthru.updateScript = nix-update-script { };
+
+  installPhase = ''
+    runHook preInstall
+    runHook dotnetInstallPhase
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    install -Dm644 ${./70-switch.rules} $out/lib/udev/rules.d/70-switch.rules
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "OmniRCM";
+      exec = "OmniRCM";
+      desktopName = "OmniRCM";
+      genericName = "A payload injector for the Nintendo Switch that aims to cover all user platforms.";
+      icon = "${finalAttrs.src}/Assets/icon.png";
+    })
+  ];
+
+  meta = {
+    description = "Payload injector for the Nintendo Switch that aims to cover all user platforms.";
+    homepage = "https://github.com/DefenderOfHyrule/OmniRCM/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "OmniRCM";
+    maintainers = with lib.maintainers; [ hypnoticocelot ];
+  };
+})
