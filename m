From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Include support for Linux 4.20
Date: Tue, 26 Feb 2019 19:21:44 +0000
Message-ID: <56080.rc260446439@nixpkgs.nixlore.dev>
In-Reply-To: <56080.patch.71c68185e69b@nixpkgs.nixlore.dev>
References: <56080@nixpkgs.nixlore.dev> <56080.patch.71c68185e69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56080#discussion_r260446439
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -11,6 +11,8 @@ in stdenv.mkDerivation rec {
>    name = "openafs-${version}-${kernel.modDirVersion}";
>    inherit version src;
>  
> +  patches = [ ./linux-4.20.patch ];

It is preferable to fetch patch from git directly using `fetchpatch`. It seems like we need these:
http://git.openafs.org/?p=openafs.git;a=patch;h=3c454b39d04f4886536267c211171dae30dc0344
http://git.openafs.org/?p=openafs.git;a=patch;h=aa80f892ec39e2984818090a6bb2047430836ee2

And this one wouldn't hurt:
http://git.openafs.org/?p=openafs.git;a=patch;h=10b02075a262dbe802266ea4bcac3936dff5dd23
