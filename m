From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add generic x86_32 support
Date: Sun, 06 Jan 2019 22:13:43 +0000
Message-ID: <52634.rc245524753@nixpkgs.nixlore.dev>
In-Reply-To: <52634.rc243742440@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev> <52634.rc243742440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634#discussion_r245524753
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -122,7 +122,9 @@ let
>        # Utility flags to test the type of platform.
>        inherit (hostPlatform)
>          isDarwin isLinux isSunOS isCygwin isFreeBSD isOpenBSD
> -        isi686 isx86_64 is64bit isAarch32 isAarch64 isMips isBigEndian;
> +        isi386 isi486 isi586 isi686 isx86_32 isx86_64
> +        is32bit is64bit
> +        isAarch32 isAarch64 isMips isBigEndian;

Feel free to remove them. At some point we should probably just start removing any stdenv.is* that is unused.
