From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin-stdenv: bootstrap with python3
Date: Mon, 13 Jan 2020 11:39:51 +0000
Message-ID: <77610.rc365760129@nixpkgs.nixlore.dev>
In-Reply-To: <77610.rc365727996@nixpkgs.nixlore.dev>
References: <77610@nixpkgs.nixlore.dev> <77610.rc365727996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77610#discussion_r365760129
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -190,13 +190,10 @@ in rec {
> [...]
>        };
>  
> -      python = super.callPackage ../../development/interpreters/python/cpython/2.7/boot.nix {
> -        CF = null;  # use CoreFoundation from bootstrap-tools
> -        configd = null;
> -      };
> -      python2 = self.python;
> +      python3 = super.python3Minimal;

It's not often we change the Python 3 expression, and when we do it goes to staging. Anyway, it's up to you.
