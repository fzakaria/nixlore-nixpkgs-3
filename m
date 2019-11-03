From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tweak cross-compilation of some netbsd stuff
Date: Sun, 03 Nov 2019 01:41:10 +0000
Message-ID: <72639.rc341832088@nixpkgs.nixlore.dev>
In-Reply-To: <72639.patch.8e912bcb30c2@nixpkgs.nixlore.dev>
References: <72639@nixpkgs.nixlore.dev> <72639.patch.8e912bcb30c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72639#discussion_r341832088
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -127,6 +127,10 @@ let
>      nativeBuildInputs = [ makeMinimal ];
>      buildInputs = [ zlib ];
>  
> +    # for some reason the build system re-runs configure with HOST_CC

```suggestion
    # The build for some reason system re-runs configure with `HOST_CC` to make
    # some `defs.mk` file which is installed.
```
