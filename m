From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 16:04:12 +0000
Message-ID: <24610.rc110944045@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110934877@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110934877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r110944045
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -0,0 +1,167 @@
> [...]
> +  # This should revert the job done by config.guess from the gcc compiler.
> +  mkSystemFromSkeleton = { cpu
> +                         , vendor ? assert false; null # optional, but fallback too complex for here
> +                         , kernel
> +                         , abi    ? assert false; null # ditto
> +                         } @ args: let
> +    getCpu = name:
> +      attrByPath [name] (throw "Unknow cpuType `${name}'.")

Thanks, fixed.
