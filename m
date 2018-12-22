From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add generic x86_32 support
Date: Sat, 22 Dec 2018 17:44:39 +0000
Message-ID: <52634.rc243742440@nixpkgs.nixlore.dev>
In-Reply-To: <52634.patch.33f4c983ed88@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev> <52634.patch.33f4c983ed88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634#discussion_r243742440
X-GitHub-Login: Ericson2314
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

FWIW, I was trying to not grow this in preference of people using `stdenv.hostPlatform.is*`. Let others decide whether that's a good goal. It's certainly not our worst source of duplication.
