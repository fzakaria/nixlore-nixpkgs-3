From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Thu, 23 Jul 2020 03:39:05 +0000
Message-ID: <23910.c662803647@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-662803647
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm halfway through setup an sdk with license accepted. The missing part would be the content of `licenses/` directory (I've copied @volth's comment and didn't work). But, you can copy the license fromanother machine.
```
{ pkgs ? import <nixpkgs> { 
  config.android_sdk.accept_license = true;
  overlays = [
    (self: super: rec {
      androidPkgs_5_0 = (super.androidenv.composeAndroidPackages {
        platformVersions = [ "21" ];
        abiVersions = [ "x86" "x86_64"];
      });
      androidsdk = androidPkgs_5_0.androidsdk.overrideAttrs (oldAttrs: {
        installPhase = oldAttrs.installPhase + ''
            mkdir -p "$out/licenses";
            echo -e "\n8933bad161af4178b1185d1a37fbf41ea5269c55" > "$out/licenses/android-sdk-license";
            echo -e "\n84831b9409646a918e30573bab4c9c91346d8abd" > "$out/licenses/android-sdk-preview-license";
        '';
      });
    })
  ];
} }:

(pkgs.buildFHSUserEnv {
  name = "android-sdk-env";
  targetPkgs = pkgs: (with pkgs;
    [
      jdk
      androidsdk
      glibc
    ]);
  runScript = "bash";
}).env
```
