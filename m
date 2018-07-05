From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Thu, 05 Jul 2018 13:39:18 +0000
Message-ID: <42794.rc200354926@nixpkgs.nixlore.dev>
In-Reply-To: <42794.rc199855579@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev> <42794.rc199855579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#discussion_r200354926
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
> @@ -4,7 +4,7 @@
>  # "nix-store --load-db" and "nix-store --register-validity
>  # --hash-given".
>  
> -{ stdenv, coreutils, jq }:
> +{ stdenv, coreutils, jq, buildPackages }:

It sounds like it would be better to stick with referring through `buildPackages`, but maybe that's my very low tolerance for magic?  I'll remove the arguments that we don't need
