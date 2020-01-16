From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Thu, 16 Jan 2020 19:39:59 +0000
Message-ID: <73262.rc367612302@nixpkgs.nixlore.dev>
In-Reply-To: <73262.patch.ff430f0ab2ea@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.patch.ff430f0ab2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r367612302
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combinePackages.nix b/pkgs/development/compilers/dotnet/combinePackages.nix
> @@ -0,0 +1,20 @@
> [...]
> +{ buildEnv, lib }:
> +let cli = builtins.head packages;
> +in
> +assert lib.assertMsg ((builtins.length packages) != 0) 
> +    ''You must include at least one package, e.g 
> +      `with dotnetCorePackages; combinePackages {
> +          packages = [ sdk_3_0 aspnetcore_2_1 ];
> +       };`'' ;

You'll probably want to switch the order of the assert and let. Otherwise you'll get the head error from having an empty list rather than the helpful message:

```
assert lib.assertMsg ((builtins.length packages) != 0) 
  ''
    ...
  '';
let
  cli = builtins.head packages;
in
```
