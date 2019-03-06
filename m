From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:25:25 +0000
Message-ID: <56985.rc263142094@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263142094
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +      # to distinguish them.
> +      debugTracePrefix ? "",
> +    }: with lib;
> +      let
> +        # Pre-processing done once, across all files passed in.
> +
> +        # Turns a list into a "set" (map where all values are null).
> +        keySet = list: builtins.listToAttrs (map (name: nameValuePair name null) list);

Can use `keySet = list: genAttrs list (name: null)`
