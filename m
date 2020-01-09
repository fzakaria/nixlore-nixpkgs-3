From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: Fix cross compilation for Android
Date: Thu, 09 Jan 2020 11:49:16 +0000
Message-ID: <76696.rc364697850@nixpkgs.nixlore.dev>
In-Reply-To: <76696.patch.c487d25825e3@nixpkgs.nixlore.dev>
References: <76696@nixpkgs.nixlore.dev> <76696.patch.c487d25825e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76696#discussion_r364697850
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -29,7 +29,9 @@ stdenv.mkDerivation rec {
>           # To be removed in coreutils-8.32.
>           ++ optional stdenv.hostPlatform.isMusl ./avoid-false-positive-in-date-debug-test.patch
>           # Fix compilation in musl-cross environments. To be removed in coreutils-8.32.
> -         ++ optional stdenv.hostPlatform.isMusl ./coreutils-8.31-musl-cross.patch;
> +         ++ optional stdenv.hostPlatform.isMusl ./coreutils-8.31-musl-cross.patch
> +         # Fix compilation in android-cross environments. To be removed in coreutils-8.32.
> +         ++ optional stdenv.hostPlatform.isAndroid ./coreutils-8.31-android-cross.patch;

If that patch also works on other platforms I rather would include it unconditionally to avoid bitrot.
