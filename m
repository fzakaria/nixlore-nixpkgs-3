From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 17:22:29 +0000
Message-ID: <21415.rc96034393@nixpkgs.nixlore.dev>
In-Reply-To: <21415.rc95991942@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.rc95991942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r96034393
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -58,16 +58,11 @@ let
> [...]
>  
> -  # stdenvOverrides is used to avoid circular dependencies for building
> -  # the standard build environment. This mechanism uses the override
> -  # mechanism to implement some staged compilation of the stdenv.
> -  #
> -  # We don't want stdenv overrides in the case of cross-building, or
> -  # otherwise the basic overridden packages will not be built with the
> -  # crossStdenv adapter.

In commit message, basically the cross stdenv cleans up after itself rather than leaving stage.nix to do it.
