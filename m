From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Wed, 08 Aug 2018 08:35:15 +0000
Message-ID: <44556.rc208499496@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208337805@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208337805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208499496
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,200 @@
> [...]
> +  catDirsRecursive = set:
> +  uniqueDirs
> +    (mapAttrsToList
> +      (n: v:
> +          if isAttrs v then
> +            collect isString (filterAttrsRecursive (n: v: isAttrs v || n == "path") v)
> +          else
> +            v)

Changed to match your suggestion in: https://github.com/NixOS/nixpkgs/pull/44556/commits/9082a6152a3bc2c27942908b529b05ab10efd224
