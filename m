From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation mesonFlags: Fix cross file logic to handle more cases
Date: Wed, 29 Apr 2020 16:47:40 +0000
Message-ID: <86254.rc417461156@nixpkgs.nixlore.dev>
In-Reply-To: <86254.rc416968374@nixpkgs.nixlore.dev>
References: <86254@nixpkgs.nixlore.dev> <86254.rc416968374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86254#discussion_r417461156
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -256,21 +256,19 @@ in rec {
> [...]
> -              armv6l   = "arm";
> -              armv7l   = "arm";
> -              i686     = "x86";
> -              x86_64   = "x86_64";
> -            };
> +            cpuFamily = platform: with platform;
> +              /**/ if isAarch64 then "arm"
> +              else if isAarch32 then "aarch64"

Fixed in https://github.com/NixOS/nixpkgs/pull/86283
