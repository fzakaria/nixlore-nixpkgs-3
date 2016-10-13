From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Thu, 13 Oct 2016 17:45:12 +0000
Message-ID: <19496.rc83272129@nixpkgs.nixlore.dev>
In-Reply-To: <19496.patch.e4cd45a30c92@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev> <19496.patch.e4cd45a30c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#discussion_r83272129
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -69,9 +69,13 @@ rec {
>    #
>    #     nix-repl> obj
>    #     { __unfix__ = «lambda»; bar = "bar"; extend = «lambda»; foo = "foo + "; foobar = "foo + bar"; }
> -  makeExtensible = rattrs:
> +  makeExtensible = makeExtensibleWithCustomName "extend";

Hah, I recently thought about doing just this, as I figured someone might need a different name, perhaps for backwards compatibility somewhere or avoiding name clashes.
