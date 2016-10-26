From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: fix kernel override logic
Date: Wed, 26 Oct 2016 02:43:29 +0000
Message-ID: <19855.rc85040953@nixpkgs.nixlore.dev>
In-Reply-To: <19855.patch.00b7a81e0d10@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev> <19855.patch.00b7a81e0d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855#discussion_r85040953
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/minimal-kernel.nix b/nixos/modules/testing/minimal-kernel.nix
> @@ -1,28 +1,42 @@
> [...]
> +    if list == [] then []
> +    else
> +      let
> +        x = head list;
> +        xs = uniqueAttrs (lib.drop 1 list) key;
> +      in [x] ++ removeAttrs x key xs;
> +
> +  uniqueReqKernConfig = uniqueAttrs config.system.requiredKernelConfig "configLine";

I don't understand what exactly you are doing here, but it looks slow and unneeded to me. Maybe use `builtins.catAttrs "configLine" config.system.requiredKernelConfig` and only if duplicate lines are really a problem, filter that list with `lists.unique`, but note the O(n^2) complexity.
