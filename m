From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Tue, 04 Sep 2018 20:17:37 +0000
Message-ID: <46056.rc215052637@nixpkgs.nixlore.dev>
In-Reply-To: <46056.rc215052256@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev> <46056.rc215052256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#discussion_r215052637
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -1,18 +1,23 @@
> [...]
> +# Enabling all targets increases output size to a multiple.
> +, withAllTargets ? false, libbfd, libopcodes
> +, enableShared ? true
>  , noSysDirs, gold ? true, bison ? null
>  }:
>  
>  let
> +  reuseLibs = enableShared && withAllTargets;

I'd advocate making it unconditional if only there was a way to prevent it from being built at all, sigh.
