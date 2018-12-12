From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:54:12 +0000
Message-ID: <51894.rc240858788@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r240858788
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/eval-modules.nix b/lib/eval-modules.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  applyConfigureModules = x: if builtins.isFunction x
> +    then x callArgs'
> +    else callArgs' // x // builtins.listToAttrs (map
> +      (name: { inherit name; value = callArgs'.${name} // x.${name}; })
> +      (builtins.filter (name: x ? ${name}) [ "args" "specialArgs" ]));
> +
> +  configArgs = let len = builtins.length configurers; in if len == 1

I wish I had a better heuristic to determine the entry point module, but all we got is a module list at this point, so this is the best I could come up with.
