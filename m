From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Thu, 05 Jul 2018 18:50:41 +0000
Message-ID: <43040.rc200453713@nixpkgs.nixlore.dev>
In-Reply-To: <43040.rc200194810@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev> <43040.rc200194810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#discussion_r200453713
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -12,33 +11,45 @@ stdenv.mkDerivation rec {
> [...]
>  
>    enableParallelBuilding = true;
>  
> -  # These should be turned back on, but see https://github.com/NixOS/nixpkgs/issues/23651
> -  # For now the tests are just breaking large swaths of the nixpkgs binary cache for Darwin,
> -  # and I'd rather have everything else work at all than have stronger assurance here.
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = true;

I wish we could just drop libuv from cmake altogether - but apparently cmake doesn't support that for some weird reason.
