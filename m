From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 19 Dec 2018 05:24:32 +0000
Message-ID: <50596.rc242794418@nixpkgs.nixlore.dev>
In-Reply-To: <50596.patch.7a5a370c2574@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.patch.7a5a370c2574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r242794418
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -109,18 +118,16 @@ rec {
> [...]
> +      libPath = "${buildAndroidndk}/libexec/android-sdk/ndk-bundle/platforms/android-${stdenv.hostPlatform.sdkVer}/arch-${hostInfo.arch}/usr/lib/";
>      in
>      runCommand "bionic-prebuilt" {} ''
>        mkdir -p $out
>        cp -r ${includePath} $out/include
> +      chmod u+w $out/include
> +      cp -r ${asmIncludePath}/* $out/include
>        chmod +w $out/include

This chmod now happens twice?
