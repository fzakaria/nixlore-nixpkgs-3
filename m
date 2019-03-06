From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:40:20 +0000
Message-ID: <56985.rc263147506@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263147506
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +                # Pad "regular" to be as wide as "directory" for aligned output.
> +                formattedType = if type == "regular" then "regular  " else type;
> +              in
> +              if debugEnableTracing
> +                then builtins.trace "${prefix}${action} ${formattedType} ${fullPath}"
> +                else id;
> +          in
> +            tracing isSourceInput;

You could use the newish `lib.debug.traceIf` function here.
