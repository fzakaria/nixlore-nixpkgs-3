From: "dicearr" <dicearr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: android licenses
Date: Fri, 29 Nov 2019 13:35:42 +0000
Message-ID: <67661.rc352134211@nixpkgs.nixlore.dev>
In-Reply-To: <67661.rc352049042@nixpkgs.nixlore.dev>
References: <67661@nixpkgs.nixlore.dev> <67661.rc352049042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67661#discussion_r352134211
X-GitHub-Login: dicearr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -254,6 +257,10 @@ rec {
>        do
>            ln -s $i $out/bin
>        done
> +
> +      # create license files in top sdk path
> +      mkdir $out/licenses
> +      ${builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (k: v: "echo -e '\n${v}' > $out/licenses/${k}") licenses))}

I have a `run-android.nix` file which is a combination of the [android documentation](https://github.com/NixOS/nixpkgs/blob/07c84f4de229cddd1abc87350bbe17a4725964b1/doc/languages-frameworks/android.section.md) with https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-549609997. Executing `$ nix-shell run-android.nix` should make the application run in the device/emulator.
```nix
with import <nixpkgs> {
  config.android_sdk.accept_license = true;
};

let androidComposition = androidenv.composeAndroidPackages {
  toolsVersion = "25.2.5";
  platformVersions = [ "28" ];
};

in (buildFHSUserEnv {
  name = "react-native-env";
  targetPkgs = pkgs: ([
    androidComposition.androidsdk
    glibc
    openjdk
    nodejs-12_x
  ]);
  runScript = ''
    ;ANDROID_HOME=${androidComposition.androidsdk}/libexec/android-sdk \
      $(npm bin)/react-native run-android
  '';
})

.env
```
