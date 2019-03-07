From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 07 Mar 2019 00:32:28 +0000
Message-ID: <56227.rc263195558@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263195558
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -50,22 +50,38 @@ in let
> [...]
>  
>    # From a minimum of `system` or `config` (actually a target triple, *not*
>    # nixpkgs configuration), infer the other one and platform as needed.
>    localSystem = lib.systems.elaborate (
>      # Allow setting the platform in the config file. This take precedence over
>      # the inferred platform, but not over an explicitly passed-in one.
> -    builtins.intersectAttrs { platform = null; } config
> +    builtins.intersectAttrs { platform = null; } config1

looks like `config.platform` deserves an option
