From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] release-cross: Try cross compiling from darwin too
Date: Wed, 15 Mar 2017 16:18:15 +0000
Message-ID: <22526.rc106211632@nixpkgs.nixlore.dev>
In-Reply-To: <22526.rc106205596@nixpkgs.nixlore.dev>
References: <22526@nixpkgs.nixlore.dev> <22526.rc106205596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22526#discussion_r106211632
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6078,7 +6078,7 @@ with pkgs;
>  
>    binutilsCross = assert targetPlatform != buildPlatform; lowPrio (
>      if targetPlatform.libc == "libSystem" then darwin.cctools_cross
> -    else forcedNativePackages.binutils.override {
> +    else forcedNativePackages.binutils-raw.override {

Both are wrong; I fix in my ghc-android branch: you need to feed in the overridden binutils into the darwin wrapper.
