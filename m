From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 13:06:45 +0000
Message-ID: <31715.rc151407613@nixpkgs.nixlore.dev>
In-Reply-To: <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151407613
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -438,13 +438,53 @@ rec {
> [...]
> -    && dirOf (builtins.toPath x) == builtins.storeDir;
> +    let
> +      toStringContext = y: "${y}";
> +    in (builtins.isString x || isPath x)
> +    && builtins.substring 0 1 (toStringContext x) == "/"
> +    && dirOf (toStringContext x) == builtins.storeDir;
> +
> +  /* Check whether a string or a path is in the store.

Same as above, it’s really a check for any value. Otherwise you have to omit the `isString`/`isPath` check.
