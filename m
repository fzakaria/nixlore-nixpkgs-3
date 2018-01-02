From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Tue, 02 Jan 2018 16:24:28 +0000
Message-ID: <26883.rc159259940@nixpkgs.nixlore.dev>
In-Reply-To: <26883.patch.ab651d2c9bab@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev> <26883.patch.ab651d2c9bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#discussion_r159259940
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -123,6 +123,8 @@ in
>    bootstrapTools = let
>      tools = import ../stdenv/linux/make-bootstrap-tools-cross.nix { system = "x86_64-linux"; };
>      maintainers = [ lib.maintainers.dezgeg ];
> -    mkBootstrapToolsJob = drv: hydraJob' (lib.addMetaAttrs { inherit maintainers; } drv);
> +    mkBootstrapToolsJob = drv:
> +      assert lib.elem drv.system (supportedSystems ++ [ "aarch64-linux" ]);

I'll eventually make `supportedSystems` include that, but I need to do a few thinks with release-lib first.
