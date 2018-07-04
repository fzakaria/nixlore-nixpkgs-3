From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Wed, 04 Jul 2018 21:12:08 +0000
Message-ID: <43040.rc200201690@nixpkgs.nixlore.dev>
In-Reply-To: <43040.rc200194810@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev> <43040.rc200194810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#discussion_r200201690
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

Yes - it's very weird that it fails so frequently. FWIW it's not just libuv that has issues on macOS with network failures. Could it be a kernel thing? Or maybe it's just no one else runs automated tests on macOS.
