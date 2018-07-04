From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Wed, 04 Jul 2018 20:42:51 +0000
Message-ID: <42794.rc200199082@nixpkgs.nixlore.dev>
In-Reply-To: <42794.rc199855579@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev> <42794.rc199855579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#discussion_r200199082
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

Yes, I had had that thought.  I wondered though if I've fixed it in the wrong place and there should be something in the way that make-closure is invoked/included/called by its callers which would cause it to use the build-system versions of coreutils and jq without my having to indirect explicitly through buildPackages.  Maybe @Ericson2314 or @dtzWill would know?
