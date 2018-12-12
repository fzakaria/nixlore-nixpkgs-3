From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:52:56 +0000
Message-ID: <51894.rc240858605@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r240858605
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/eval-modules.nix b/lib/eval-modules.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # so it would result in an error.
> +  callArgs' = callArgs // { inherit modules; };
> +
> +  applyConfigureModules = x: if builtins.isFunction x
> +    then x callArgs'
> +    else callArgs' // x // builtins.listToAttrs (map
> +      (name: { inherit name; value = callArgs'.${name} // x.${name}; })
> +      (builtins.filter (name: x ? ${name}) [ "args" "specialArgs" ]));

If `configureModules` is just an attrset rather than a function mapping the existing attrset, I would expect the attributes `args` and `specialArgs` to be merged with the existing attrset.
