From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 17:55:37 +0000
Message-ID: <83793.rc400384238@nixpkgs.nixlore.dev>
In-Reply-To: <83793.patch.7aacf5f93aec@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev> <83793.patch.7aacf5f93aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#discussion_r400384238
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -31,7 +31,19 @@ self: super: let
> [...]
> +    mkDerivation = args: stdenv.mkDerivation (args // {
> +      outputs = if stdenv?outputs then
> +        stdenv.outputs ++ optional (!(any (x: x=="dev") stdenv.outputs)) "dev"
> +      else [ "out" "dev" ];
> +    });
> +  };
> +
> +  staticAdapters = [ makeStaticLibraries addDevOutput addDevOutput ]

```suggestion
  staticAdapters = [ makeStaticLibraries propagateBuildInputs addDevOutput ]
```
