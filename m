From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sat, 22 Apr 2017 07:21:39 +0000
Message-ID: <25099.rc112804582@nixpkgs.nixlore.dev>
In-Reply-To: <25099.rc112789201@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.rc112789201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112804582
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -49,6 +49,13 @@
>    # be defined internally as the produced package set as itself.
>    buildPackages
>  
> +, # The package set used in the next stage. If null, `__targetPackages` will be
> +  # defined internally as the produced package set as itself.
> +  #
> +  # THIS IS A HACK for compilers that don't think critically about cross-
> +  # compilation. Please do *not* use unless you really know what you are doing.

GHC, certain GCC stages as exists, cc-wrapper with libc.
