From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Thu, 16 Jan 2020 19:35:16 +0000
Message-ID: <73262.rc367610016@nixpkgs.nixlore.dev>
In-Reply-To: <73262.patch.ff430f0ab2ea@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.patch.ff430f0ab2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r367610016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combinePackages.nix b/pkgs/development/compilers/dotnet/combinePackages.nix
> @@ -0,0 +1,20 @@
> +{ packages }: 
> +{ buildEnv, lib }:
> +let cli = builtins.head packages;
> +in
> +assert lib.assertMsg ((builtins.length packages) != 0) 
> +    ''You must include at least one package, e.g

```suggestion
    ''You must include at least one package, e.g
```
