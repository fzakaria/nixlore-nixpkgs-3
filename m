From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 16:52:41 +0000
Message-ID: <44616.rc208306463@nixpkgs.nixlore.dev>
In-Reply-To: <44616.patch.c188825b37cf@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev> <44616.patch.c188825b37cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#discussion_r208306463
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -201,6 +201,13 @@ in rec {
>    };
>  
>    overrides = super: {
> +    Accelerate = stdenv.lib.overrideDerivation super.Accelerate (drv: {
> +      __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [

I don't think this is necessary since these paths are part of the Accelerate framework itself.
