From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 05:52:09 +0000
Message-ID: <578640.rc4908846157@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4403440457@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4403440457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4908846157
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +        # If "goSum" is supplied then it can cause the vendor directory to rebuild.
> +        # Attach the hash name of the "go.sum" file so we can rebuild when it changes.
> +        suffix = lib.optionalString (
> +          goSum != null
> +        ) "-${(lib.removeSuffix "-go.sum" (lib.removePrefix "${builtins.storeDir}/" goSum))}";
> +      in
> +      "${prefix}go-modules${suffix}",

ah nice right thanks.
