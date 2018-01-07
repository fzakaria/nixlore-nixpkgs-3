From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Low-impact cross fixes
Date: Sun, 07 Jan 2018 15:30:17 +0000
Message-ID: <33474.rc160052485@nixpkgs.nixlore.dev>
In-Reply-To: <33474.patch.29e8c667876f@nixpkgs.nixlore.dev>
References: <33474@nixpkgs.nixlore.dev> <33474.patch.29e8c667876f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33474#discussion_r160052485
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>    # These should be turned back on, but see https://github.com/NixOS/nixpkgs/issues/23651
>    # For now the tests are just breaking large swaths of the nixpkgs binary cache for Darwin,
>    # and I'd rather have everything else work at all than have stronger assurance here.
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = !stdenv.isDarwin && stdenv.buildPlatform == stdenv.hostPlatform;

We shouldn't propagate this everywhere. Stdenv should just disable doCheck when cross compiling.
