From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 21 Apr 2020 06:17:25 +0000
Message-ID: <84072.rc411899854@nixpkgs.nixlore.dev>
In-Reply-To: <84072.patch.480c8d199166@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.patch.480c8d199166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r411899854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -186,6 +202,16 @@ in with passthru; stdenv.mkDerivation {
>      export NIX_CFLAGS_COMPILE+=" -DTHREAD_STACK_SIZE=0x100000"
>    '';
>  
> +  preBuild = optionalString (pythonOlder "3.8") ''

use patches
