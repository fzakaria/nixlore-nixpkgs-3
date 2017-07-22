From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Sat, 22 Jul 2017 15:51:51 +0000
Message-ID: <27522.rc128899430@nixpkgs.nixlore.dev>
In-Reply-To: <27522.patch.15776462b22a@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev> <27522.patch.15776462b22a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#discussion_r128899430
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = stdenv.lib.optional (!stdenv.isLinux) libiconv;
>  
> +  enableParallelBuilding = false;

I've been having trouble building `libunistring` on openSUSE using nix, which I only solved by using an overlay that disabled tests for that particular library. It always got stuck in the `test-lock` test with full CPU usage. Does this solve that particular issue? I think I had the same problem with `findutils`. Let me see if I can recreate the issue on that particular machine.
