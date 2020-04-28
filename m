From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation mesonFlags: Fix cross file logic to handle more cases
Date: Tue, 28 Apr 2020 22:44:57 +0000
Message-ID: <86254.rc416968374@nixpkgs.nixlore.dev>
In-Reply-To: <86254.patch.cf858e6d57c4@nixpkgs.nixlore.dev>
References: <86254@nixpkgs.nixlore.dev> <86254.patch.cf858e6d57c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86254#discussion_r416968374
X-GitHub-Login: matthewbauer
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

this looks wrong
