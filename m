From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix R_AARCH64_ABS32 on aarch64
Date: Tue, 17 Apr 2018 19:08:30 +0000
Message-ID: <39082.rc182193661@nixpkgs.nixlore.dev>
In-Reply-To: <39082.patch.5ce2d3355d4b@nixpkgs.nixlore.dev>
References: <39082@nixpkgs.nixlore.dev> <39082.patch.5ce2d3355d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39082#discussion_r182193661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -64,6 +64,12 @@ stdenv.mkDerivation rec {
> [...]
>      # https://sourceware.org/bugzilla/show_bug.cgi?id=22868
>      ./gold-symbol-visibility.patch
> +
> +  ] ++ stdenv.lib.optionals targetPlatform.isAarch64 [
> +    # Version 2.30 introduced strict requirements on ELF relocations which cannot
> +    # be satisfied on aarch64 platform. Add backported fix from bugzilla.
> +    # https://sourceware.org/bugzilla/show_bug.cgi?id=22764
> +    ./relax-R_AARCH64_ABS32-R_AARCH64_ABS16-absolute.patch

Using `fetchpatch { url = "https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=patch;h=279b2f94168ee91e02ccd070d27c983fc001fe12;hp=f3b91ed8f96a4d41eef1c64a7e77c406ec763612"; sha256 = "..."};` was not possible here because the patch was adapted?
