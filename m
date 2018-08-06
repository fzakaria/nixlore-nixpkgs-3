From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.04.14 -> 4.15.2018.08.03
Date: Mon, 06 Aug 2018 09:01:01 +0000
Message-ID: <44533.rc207819236@nixpkgs.nixlore.dev>
In-Reply-To: <44533.patch.d043a30d62ad@nixpkgs.nixlore.dev>
References: <44533@nixpkgs.nixlore.dev> <44533.patch.d043a30d62ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44533#discussion_r207819236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,22 +1,21 @@
>  { stdenv, buildPackages, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
>  
>  buildLinux (args // rec {
> -  version = "4.15.2018.04.14";
> +  version = "4.15.2018.08.03";
>    modDirVersion = "4.15.0";

Looking at the `buildLinux` expression in https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix#L94, it adds bison for 4.16er kernels. Is it the case that the kernel version was rebased to a 4.16er kernel?
