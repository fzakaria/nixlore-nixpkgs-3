From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Fri, 22 Feb 2019 16:35:48 +0000
Message-ID: <56197.rc259416867@nixpkgs.nixlore.dev>
In-Reply-To: <56197@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#discussion_r259416867
X-GitHub-Login: Ericson2314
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

This is stuff for LLVM?
