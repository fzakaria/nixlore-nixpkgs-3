From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 12 May 2020 13:18:10 +0000
Message-ID: <84072.rc423724817@nixpkgs.nixlore.dev>
In-Reply-To: <84072.patch.480c8d199166@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.patch.480c8d199166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r423724817
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -96,6 +99,10 @@ let
>        # libuuid, slowing down program startup a lot).
>        ./no-ldconfig.patch
>  
> +      # Optimize symbol tables for the sake of dynamic linking.
> +      # Significant for Python because of extension modules.
> +      ./link-opt.patch
> +

```suggestion
```
Unnecessary new line
