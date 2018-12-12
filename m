From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:46:12 +0000
Message-ID: <51894.rc240857427@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r240857427
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/eval-modules.nix b/lib/eval-modules.nix
> @@ -0,0 +1,59 @@
> [...]
> +  , pkgs ? null
> +  , check ? true
> +  }:
> +  let
> +    evalModule = rec {
> +      _file = toString ./eval-modules.nix;
> +      key = _file;
> +      config = lib.mkMerge [

Or should I have gone with `lib.optionalAttrs` to add `pkgs` to `_module.args`?
