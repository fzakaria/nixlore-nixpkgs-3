From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 13:10:46 +0000
Message-ID: <32954.rc158489263@nixpkgs.nixlore.dev>
In-Reply-To: <32954.rc158484843@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev> <32954.rc158484843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#discussion_r158489263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -64,6 +65,25 @@ stdenv.mkDerivation ({
> [...]
>           patch extends the search path by "/run/current-system/sw/bin". */
>        ./fix_path_attribute_in_getconf.patch
> +
> +      /* Allow running with RHEL 6 -like kernels.  The patch adds an exception
> +        for glibc to accept 2.6.32 and to tag the ELFs as 2.6.32-compatible
> +        (otherwise the loader would refuse libc).
> +        Note that glibc will fully work only on their heavily patched kernels
> +        and we lose early mismatch detection on 2.6.32.

@edolstra: when glibc detects an old kernel, it dies with a readable message (_kernel too old_).  That gets disabled for 2.6.32 in this PR, so if someone used that version _without_ the RHEL patches, it would be hard to debug &ndash; she wouldn't get any readable message and instead, some glibc functions would be failing (`ENOSYS` etc.)
