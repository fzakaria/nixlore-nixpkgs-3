From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Thu, 08 Jun 2017 09:21:39 +0000
Message-ID: <26381.rc120838820@nixpkgs.nixlore.dev>
In-Reply-To: <26381.rc120772012@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.rc120772012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120838820
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
> @@ -0,0 +1,21 @@
> [...]
> +  builder: generic builder for all Erlang versions;
> +  gargs: arguments passed to the generic-builder, used mostly to customize dependencies;
> +  args: arguments merged into version-specific args, used mostly to enable/disable high-level OTP
> +    features, like ODBC or WX support;
> +
> +  Please note that "mkDerivation" defined here is the one called from R16.nix and similar files.
> +  */
> +  callErlang = drv: gargs: args: pkgs.callPackage drv (

I have applied this patch
