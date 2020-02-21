From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 21 Feb 2020 18:51:08 +0000
Message-ID: <76420.c589785194@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-589785194
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I had to modify the `shell.nix` in order for the emulator to be able to run. Note how I'm fairly new to nix:
```
{ pkgs ? import <nixpkgs> {} }:

let
  flutter = (import (builtins.fetchTarball
    "https://github.com/babariviere/nixpkgs/archive/flutter-init.tar.gz") {}).flutter;
in pkgs.mkShell {
  buildInputs = [
    flutter
  ];

  #ANDROID_HOME = "${pkgs.androidsdk_9_0}/libexec/android-sdk";
  #ANDROID_SDK_ROOT = "/home/tgunnoe/Android/Sdk";
  PKG_CONFIG_PATH = "${pkgs.pkgconfig}/bin";
  LD_LIBRARY_PATH = "${pkgs.xorg.libX11}/lib:${pkgs.libpulseaudio}/lib:${pkgs.libGL}/lib:${pkgs.nss}/lib:${pkgs.nspr}/lib:${pkgs.expat}/lib:${pkgs.xorg.libXcomposite}/lib:${pkgs.xorg.libXcursor}/lib:${pkgs.libvirt}/lib:${pkgs.qt5.full}/lib:${pkgs.llvmPackages.bintools}/lib:${pkgs.xorg.libXdamage}/lib:${pkgs.xorg.libXfixes}/lib:${pkgs.xorg.libxcb}/lib:${pkgs.xorg.libXext}/lib:${pkgs.xorg.libXi}/lib:${pkgs.xorg.libXrender}/lib:${pkgs.xorg.libXtst}/lib:${pkgs.alsaLib}/lib:${pkgs.libuuid}/lib:/nix/store/jpcbjydfkc5ibpg74wxl92gzf2plmh1x-extra-utils/lib";
  ANDROID_EMULATOR_USE_SYSTEM_LIBS=1;
  shellHook=''
      export _JAVA_AWT_WM_NONREPARENTING=1
    '';
  #LD_LIBRARY_PATH = "${pkgs.stdenv.lib.makeLibraryPath buildInputs}:${LD_LIBRARY_PATH}";
}
```
I'm sure there is a better way instead of listing out every package needed in `LD_LIBRARY_PATH` ?
These requirements match what's required for android-studio to run as well: https://github.com/NixOS/nixpkgs/blob/e2b4abe3c8f2e09adfc6a52007841d1b96c89371/pkgs/applications/editors/android-studio/common.nix#L95

Surely there's a way to, say, match the runtime libraries for another program? I thought that to be the purpose of `*buildInputs` but I am mistaken.

In any case, I believe there's some needed additions for flutter to work out of the box.
