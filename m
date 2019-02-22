From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Fri, 22 Feb 2019 18:07:36 +0000
Message-ID: <56197.rc259452895@nixpkgs.nixlore.dev>
In-Reply-To: <56197.rc259416867@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev> <56197.rc259416867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#discussion_r259452895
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

It uses bionic which would still make since. Right now we also use the NDKs c compiler which isn’t really necessary although it does save us building gcc for android. Since we have androidndk in hydra now i think it becomes easier to do that.
