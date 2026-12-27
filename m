From: "elianora" <elianora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.evdi: Build fails due to missing drm_fb_helper.h
Date: Sun, 27 Dec 2026 07:28:59 +0000
Message-ID: <606937.c8114862975@nixpkgs.nixlore.dev>
In-Reply-To: <606937@nixpkgs.nixlore.dev>
References: <606937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606937#issuecomment-8114862975
X-GitHub-Login: elianora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227072859.EkQRnTCF1QU22FvifgQKDKL6_HBMgUE25pe8m_pQLfk@z>

Upon further research, looking into the v1.15.1 tag of the upstream project, no release compatible with 7.4 has been made yet, but the code that fixes this issue is in the main branch. I can't figure out how to actually override the patches to stick, as no matter what I do it seems to use the old version when I use `overrideAttrs` on `config.book.kernelPackages.evdi`.

I attempted this
```nix
config.boot.extraModulePackages = [
  (config.boot.kernelPackages.evdi.overrideAttrs (finalAttrs: previousAttrs: {
    patches = previousAttrs.patches ++ [
      ./replace-includes.patch
    ];
  }))
];
```
With this patch:
```patch
--- a/module/evdi_drm_drv.h
+++ b/module/evdi_drm_drv.h
@@ -36,7 +36,7 @@
 #include <drm/drm_rect.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_framebuffer.h>
-#include <drm/drm_fb_helper.h>
+#include <drm/clients/drm_fbdev_helper.h>

 #include "evdi_debug.h"
 #include "tests/evdi_test.h"
--- a/module/evdi_fb.c
+++ b/module/evdi_fb.c
@@ -19,7 +19,7 @@
 #endif
 #include <drm/drm_crtc.h>
 #include <drm/drm_crtc_helper.h>
-#include <drm/drm_fb_helper.h>
+#include <drm/clients/drm_fbdev_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_print.h>
 #ifdef EVDI_HAVE_ATOMIC_DIRTYFB
```
Which should theoretically fix the issue, but it still complains about not being able to include `drm/drm_fb_helper`. I suspect this is merely me not understanding how to properly override the derivation in my case.

I also tried overriding the `src` and `version` attributes using `overrideAttrs` to point to the latest commit to main in the evdi repository, but my system still tries to use 1.15.1 for some reason I cannot decipher.

EDIT:
I have since realized I was trying to install the `displaylink` package, which uses `makeLibraryPath` to pull in `linuxPackages.evdi` [here](https://github.com/NixOS/nixpkgs/blob/a70507a5bf7d2cf17e49402ec3da4471a4d2867d/pkgs/by-name/di/displaylink/package.nix#L22). I'm not completely sure how to properly override the `linuxPackages.evdi` package via an overlay in both the kernel modules and the system packages, so I am just going to accept this will likely not work until the `evdi` repository creates a release and nixpkgs is updated.

EDIT 2:
~~For anyone running into the same issue and trying to override the kernel module packages like I am, the `boot.initrd.kernelModules` array with `"evdi"` inside of it was causing it to continue to try to build the 1.15.1 version.~~

EDIT 3:
I was able to get it working by overriding the source - the actual culprit adding the old `evdi` package was `config.services.xserver.videoDrivers = [ "displaylink" ];` as can be seen [here](https://github.com/NixOS/nixpkgs/blob/48ba9d27ecded5e6f72fc9e92b9d379fbd790789/nixos/modules/hardware/video/displaylink.nix#L10).

To override I did the following:

default.nix (primary config entrypoint, wherever that may be on your system)
```nix
{ config, lib, pkgs, ... }:

let
  displaylink-latest = pkgs.callPackage ./displaylink.nix {
    inherit evdi-latest lib;
    stdenv = pkgs.stdenv;
    unzip = pkgs.unzip;
    util-linux = pkgs.util-linux;
    libusb1 = pkgs.libusb1;
    makeBinaryWrapper = pkgs.makeBinaryWrapper;
    requireFile = pkgs.requireFile;
  };

  evdi-latest = pkgs.callPackage ./evdi.nix {
    inherit lib;
    stdenv = pkgs.stdenv;
    fetchFromGitHub = pkgs.fetchFromGitHub;
    kernel = config.boot.kernelPackages.kernel;
    kernelModuleMakeFlags = config.boot.kernelPackages.kernelModuleMakeFlags;
    libdrm = pkgs.libdrm;
    python3 = pkgs.python3;
  };
in
{
  # NOTE:
  # This configuration is currently specific to KDE Plasma.
  # If you add more display managers, this will need refactored!
  #
  # SEE:
  # https://wiki.nixos.org/wiki/Displaylink
  options.android-tablet.enable = lib.mkEnableOption "Enable attached Android tablet";
  config = lib.mkIf config.android-tablet.enable {
    boot = {
      extraModulePackages = [
        evdi-latest
      ];

      kernelModules = [
        "evdi"
      ];

      initrd.kernelModules = [
        "evdi"
      ];
    };

    environment = {
      etc."X11/xorg.conf.d/40-displaylink.conf".text = ''
        Section "OutputClass"
          Identifier  "DisplayLink"
          MatchDriver "evdi"
          Driver      "modesetting"
          Option      "TearFree" "true"
          Option      "AccelMethod" "none"
        EndSection
      '';

      systemPackages = [
        displaylink-latest
      ];

      variables.KWIN_DRM_PREFER_COLOR_DEPTH = "24";
    };

    powerManagement = {
      powerDownCommands = ''
        #flush any bytes in pipe
        while read -r -n 1 -t 1 < /tmp/PmMessagesPort_out; do : ; done;

        #suspend DisplayLinkManager
        echo "S" > /tmp/PmMessagesPort_in

        #wait until suspend of DisplayLinkManager finish
        if [ -f /tmp/PmMessagesPort_out ]; then
          #wait until suspend of DisplayLinkManager finish
          read -r -n 1 -t 10 < /tmp/PmMessagesPort_out
        fi
      '';

      resumeCommands = ''
        #resume DisplayLinkManager
        echo "R" > /tmp/PmMessagesPort_in
      '';
    };

    services = {
      udev.packages = [ displaylink-latest ];
      xserver = {
        displayManager.sessionCommands = ''
          ${lib.getBin pkgs.xrandr}/bin/xrandr --setprovideroutputsource 1 0
        '';

        externallyConfiguredDrivers = [ "displaylink" ];
        videoDrivers = [
          # NOTE:
          # This will add the base evdi kernel module to the list automatically if not overriden!
          # The commented out section will not work, so manually perform the effects of displaylink!
          #
          # SEE:
          # https://github.com/NixOS/nixpkgs/blob/48ba9d27ecded5e6f72fc9e92b9d379fbd790789/nixos/modules/hardware/video/displaylink.nix#L10
          # "displaylink"
          "modesetting"
        ];
      };
    };

    systemd.services.dlm = {
      enable = true;
      requires = [ "systemd-udevd.service" ];
      after = [ "systemd-udevd.service" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${displaylink-latest}/bin/DisplayLinkManager";
        User = "root";
        Group = "root";
        Restart = "on-failure";
        RestartSec = 5;
        LogsDirectory = "displaylink";
      };
    };
  };
}
```
displaylink.nix
(99-displaylink.rules can be found [here](https://github.com/NixOS/nixpkgs/blob/69d17f6bbd296e99cc2678b26c51893bab79e2ba/pkgs/by-name/di/displaylink/99-displaylink.rules))
```nix
{
  evdi-latest,
  stdenv,
  lib,
  unzip,
  util-linux,
  libusb1,
  makeBinaryWrapper,
  requireFile,
}:

let
  bins =
    if stdenv.hostPlatform.system == "x86_64-linux" then
      "x64-ubuntu-1604"
    else if stdenv.hostPlatform.system == "i686-linux" then
      "x86-ubuntu-1604"
    else if stdenv.hostPlatform.system == "aarch64-linux" then
      "aarch64-linux-gnu"
    else
      throw "Unsupported architecture";
  libPath = lib.makeLibraryPath [
    stdenv.cc.cc
    util-linux
    libusb1
    evdi-latest
  ];
in
stdenv.mkDerivation (finalAttrs: {
  pname = "displaylink";
  version = "6.3.0-48";

  src = requireFile rec {
    name = "displaylink-630.zip";
    hash = "sha256-cmmFbHUnBgxRMhXOG1o2/vB02Oicq4m8qxPfNCrM4Jg=";
    message = ''
      In order to install the DisplayLink drivers, you must first
      comply with DisplayLink's EULA and download the binaries and
      sources from here:

      https://www.synaptics.com/products/displaylink-usb-graphics-software-ubuntu-63

      Once you have downloaded the file, please use the following
      commands and re-run the installation:

      mv $PWD/"DisplayLink USB Graphics Software for Ubuntu6.3-EXE.zip" $PWD/${name}
      nix-prefetch-url file://$PWD/${name}

      Alternatively, you can use the following command to download the
      file directly:

      nix-prefetch-url --name ${name} https://www.synaptics.com/sites/default/files/exe_files/2026-06/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.3-EXE.zip
    '';
  };

  nativeBuildInputs = [
    makeBinaryWrapper
    unzip
  ];

  unpackPhase = ''
    runHook preUnpack
    unzip $src
    chmod +x displaylink-driver-${finalAttrs.version}.run
    ./displaylink-driver-${finalAttrs.version}.run --target . --noexec --nodiskspace
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    install -Dt $out/lib/displaylink *.spkg
    install -Dm755 ${bins}/DisplayLinkManager $out/bin/DisplayLinkManager
    mkdir -p $out/lib/udev/rules.d $out/share
    cp ${./99-displaylink.rules} $out/lib/udev/rules.d/99-displaylink.rules
    patchelf \
      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
      --set-rpath ${libPath} \
      $out/bin/DisplayLinkManager
    wrapProgram $out/bin/DisplayLinkManager \
      --chdir "$out/lib/displaylink"

    # We introduce a dependency on the source file so that it need not be redownloaded everytime
    echo $src >> "$out/share/workspace_dependencies.pin"

    runHook postInstall
  '';

  dontStrip = true;
  dontPatchELF = true;

  meta = {
    description = "DL-7xxx, DL-6xxx, DL-5xxx, DL-41xx and DL-3x00 Driver for Linux";
    homepage = "https://www.displaylink.com/";
    hydraPlatforms = [ ];
    license = lib.licenses.unfree;
    mainProgram = "DisplayLinkManager";
    maintainers = [ ];
    platforms = [
      "x86_64-linux"
      "i686-linux"
      "aarch64-linux"
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
})
```
evdi.nix
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  kernel,
  kernelModuleMakeFlags,
  libdrm,
  python3,
}:
let
  python3WithLibs = python3.withPackages (
    ps: with ps; [
      pybind11
    ]
  );
in
stdenv.mkDerivation (finalAttrs: {
  pname = "evdi";
  version = "2026-12-27-073000-0500";

  src = fetchFromGitHub {
    owner = "DisplayLink";
    repo = "evdi";
    rev = "bd30781170116687cc6bc8615231dc8a9ab74205";
    hash = "sha256-f0RYmDbF5wdCEcfaNuv+7SdrDmbFluSTRSM9hIRo1Lk=";
  };

  env.CFLAGS = toString [
    "-Wno-error"
    "-Wno-error=sign-compare"
  ];

  postBuild = ''
    # Don't use makeFlags for userspace stuff
    make library pyevdi
  '';

  nativeBuildInputs = kernel.moduleBuildDependencies;
  buildInputs = [
    kernel
    libdrm
    python3WithLibs
  ];

  makeFlags = kernelModuleMakeFlags ++ [
    "KVER=${kernel.modDirVersion}"
    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "DESTDIR=${placeholder "out"}"
  ];

  buildFlags = [ "module" ];
  installFlags = [
    "-C"
    "module"
  ];

  hardeningDisable = [
    "format"
    "pic"
    "fortify"
  ];

  postInstall = ''
    install -Dm755 library/libevdi.so $out/lib/libevdi.so
  '';

  enableParallelBuilding = true;
  meta = {
    broken = kernel.kernelOlder "4.19";
    changelog = "https://github.com/DisplayLink/evdi/releases/tag/v${finalAttrs.version}";
    description = "Extensible Virtual Display Interface";
    homepage = "https://www.displaylink.com/";
    license = with lib.licenses; [
      mit
      lgpl21Plus
      gpl2Only
    ];
    maintainers = [ ];
    platforms = lib.platforms.linux;
  };
})
```
