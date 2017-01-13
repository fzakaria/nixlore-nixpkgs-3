From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 03:21:21 +0000
Message-ID: <21388.rc95931854@nixpkgs.nixlore.dev>
In-Reply-To: <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev> <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#discussion_r95931854
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -58,15 +58,11 @@ let
> [...]
> -  #
> -  # We don't want stdenv overrides in the case of cross-building, or
> -  # otherwise the basic overridden packages will not be built with the
> -  # crossStdenv adapter.
> +  # stdenvOverrides is used to avoid having multiple of versions
> +  # of certain dependencies that were used in bootstrapping the
> +  # standard environment.
>    stdenvOverrides = self: super:

https://github.com/NixOS/nixpkgs/pull/21415 will imminently do half of this. See `pkgs/stdenv/cross/default.nix` for dealing with the rest.
