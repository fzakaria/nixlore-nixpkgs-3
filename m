From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Wed, 08 Aug 2018 08:35:36 +0000
Message-ID: <44556.rc208499593@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208329836@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208329836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208499593
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +  specs = mapAttrsToList
> +    (n: v:
> +      let
> +        name = n + ".json";
> +        path = if isAttrs v then pkgs.writeText name (builtins.toJSON v) else v;
> +      in
> +        { inherit name; inherit path; })

Changed to match your suggestion in: https://github.com/NixOS/nixpkgs/pull/44556/commits/9082a6152a3bc2c27942908b529b05ab10efd224
