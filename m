From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: fix kernel override logic
Date: Wed, 26 Oct 2016 07:51:42 +0000
Message-ID: <19855.rc85066323@nixpkgs.nixlore.dev>
In-Reply-To: <19855.rc85040953@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev> <19855.rc85040953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855#discussion_r85066323
X-GitHub-Login: ghost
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

Unfortunately, the `unique` must be used, or the test will fail with an error.
I changed the code, please review.
