From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Fri, 22 Feb 2019 16:39:43 +0000
Message-ID: <56197.rc259418373@nixpkgs.nixlore.dev>
In-Reply-To: <56197.rc259416867@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev> <56197.rc259416867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#discussion_r259418373
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -79,8 +79,11 @@ rec {
> [...]
>      bintools = binutils;
>      libc = targetAndroidndkPkgs.libraries;
> +    passthru = { inherit androidndk; };
>      extraBuildCommands = ''
> -      echo "-D__ANDROID_API__=${stdenv.targetPlatform.sdkVer}" >> $out/nix-support/cc-cflags
> +      echo "-D__ANDROID_API__=${stdenv.targetPlatform.sdkVer} " >> $out/nix-support/cc-cflags
> +      echo "-target ${stdenv.targetPlatform.config} " >> $out/nix-support/cc-cflags
> +      echo "--gcc-toolchain=${androidndk}/libexec/android-sdk/ndk-bundle/toolchains/${targetInfo.triple}-${targetInfo.gccVer}/prebuilt/${hostInfo.double} " >> $out/nix-support/cc-cflags

Yeah androidndk 18+ is using clang + ld.bfd. Apparently they are planning to move lld eventually. Maybe this would be a good chance to get rid of their toolchain completely and just use gccCrossStageStatic?
