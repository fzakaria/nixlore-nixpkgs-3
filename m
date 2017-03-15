From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] release-cross: Try cross compiling from darwin too
Date: Wed, 15 Mar 2017 15:58:27 +0000
Message-ID: <22526.rc106205596@nixpkgs.nixlore.dev>
In-Reply-To: <22526.patch.c8b8f0c7c931@nixpkgs.nixlore.dev>
References: <22526@nixpkgs.nixlore.dev> <22526.patch.c8b8f0c7c931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22526#discussion_r106205596
X-GitHub-Login: copumpkin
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

Why? `binutils-raw` is very rarely what you want, as the GNU tools in it often screw up Mach-O binaries.
