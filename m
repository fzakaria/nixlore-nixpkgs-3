From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Thu, 16 Jan 2020 19:29:04 +0000
Message-ID: <73262.rc367607197@nixpkgs.nixlore.dev>
In-Reply-To: <73262.patch.1b8d54b48d54@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.patch.1b8d54b48d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r367607197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -0,0 +1,40 @@
> +/*
> +How to combine packages for use in development:
> +dotnetCombined = with dotnetCorePackages; combinePackages { packages = [ sdk_3_1 sdk_2_2 sdk_3_0 sdk aspnetcore_2_1 ]; }

```suggestion
dotnetCombined = with dotnetCorePackages; combinePackages [ sdk_3_1 sdk_2_2 sdk_3_0 sdk aspnetcore_2_1 ];
```
