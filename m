From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: fix perl commands
Date: Sun, 19 Jan 2020 09:34:53 +0000
Message-ID: <77996.rc368279235@nixpkgs.nixlore.dev>
In-Reply-To: <77996.patch.38eb6467c31f@nixpkgs.nixlore.dev>
References: <77996@nixpkgs.nixlore.dev> <77996.patch.38eb6467c31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77996#discussion_r368279235
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
> @@ -18,13 +18,15 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      ncurses cpio gperf jansson
>      cdrkit flex bison qemu pcre augeas libxml2 acl libcap libcap_ng libconfig
>      systemd fuse yajl libvirt gmp readline file hivex
> -    numactl xen libapparmor getopt perlPackages.ModuleBuild
> -  ] ++ (with perlPackages; [ perl libintl_perl GetoptLong SysVirt ])
> +    numactl xen libapparmor getopt
> +    perlPackages.perl

Removed `perl` from `perlDeps`.
