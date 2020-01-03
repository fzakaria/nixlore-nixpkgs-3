From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Fri, 03 Jan 2020 10:50:28 +0000
Message-ID: <76857.rc362769391@nixpkgs.nixlore.dev>
In-Reply-To: <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r362769391
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,31 +90,70 @@ rec {
> [...]
> +              # By using the //, we are deduplicating modules with the same key
> +        in attrValues (flattenKeys keys);
> +
> +    in modulesPath: modules: args:
> +      filterModules modulesPath (collectStructuredModules unknownModule "" modules args);
> +
> +  # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
> +  fullyUnifyModuleSyntax = args: fallbackFile: fallbackKey: m:

This seems to have a higher-level goal than unifying syntax. What about `loadModule`?
