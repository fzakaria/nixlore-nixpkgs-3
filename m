From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Wed, 11 Dec 2019 20:09:29 +0000
Message-ID: <73262.rc356809373@nixpkgs.nixlore.dev>
In-Reply-To: <73262.patch.1b8d54b48d54@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.patch.1b8d54b48d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r356809373
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  /*
> +  How to combine packages for use in development:
> +  latestCombined = combinePackages {
> +    cli=sdk_3_1_preview;
> +    withSdks = [ sdk_2_2 sdk_3_0 sdk_3_1_preview ];
> +    withRuntimes = [ aspnetcore_2_1 sdk_3_0 sdk_2_2 sdk_3_1_preview  ];
> +  };
> +  */

may be worthwhile to put this at the top of the file, as that is what people generally see when they first open it
