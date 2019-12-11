From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Wed, 11 Dec 2019 20:16:45 +0000
Message-ID: <73262.rc356812536@nixpkgs.nixlore.dev>
In-Reply-To: <73262.patch.ff430f0ab2ea@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.patch.ff430f0ab2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r356812536
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combinePackages.nix b/pkgs/development/compilers/dotnet/combinePackages.nix
> @@ -0,0 +1,23 @@
> +{ cli
> +, withRuntimes ? [] 
> +, withSdks ? [] 
> +}:
> +  assert (builtins.length withRuntimes) != 0 || (builtins.length withSdks) != 0;

Better user experience:
```suggestion
  lib.assertMsg ((builtins.length withRuntimes) != 0 || (builtins.length withSdks) != 0) 
    ''You must include at least one runtime or sdk, e.g 
      `with dotnetCorePackages; combinePackages {
          withSdks = [ sdk_3_0 ]; 
          withRuntimes = [ aspnetcore_2_1  ];
       };`'';
  ;
```
