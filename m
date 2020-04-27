From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] coreutils: 8.31 -> 8.32
Date: Mon, 27 Apr 2020 17:08:20 +0000
Message-ID: <85953.rc415992760@nixpkgs.nixlore.dev>
In-Reply-To: <85953.rc414829838@nixpkgs.nixlore.dev>
References: <85953@nixpkgs.nixlore.dev> <85953.rc414829838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85953#discussion_r415992760
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -17,21 +17,14 @@ with lib;
> [...]
> -         # Fix failing test with musl. See https://lists.gnu.org/r/coreutils/2019-05/msg00031.html
> -         # To be removed in coreutils-8.32.
> -         ++ optional stdenv.hostPlatform.isMusl ./avoid-false-positive-in-date-debug-test.patch
> -         # Fix compilation in musl-cross environments. To be removed in coreutils-8.32.
> -         ++ optional stdenv.hostPlatform.isMusl ./coreutils-8.31-musl-cross.patch
> -         # Fix compilation in android-cross environments. To be removed in coreutils-8.32.
> -         ++ [ ./coreutils-8.31-android-cross.patch ];
> +  patches = optional stdenv.hostPlatform.isCygwin ./coreutils-8.23-4.cygwin.patch;

@lovesegfault Could you, please, remove the other bit too?
https://github.com/NixOS/nixpkgs/blob/51fa4f0d9a9d6491d9b39a0d1e34f804bd05587c/pkgs/tools/misc/coreutils/default.nix#L67
If the patch is gone, nothing will change configure.ac, so there is no need to regenerate.
