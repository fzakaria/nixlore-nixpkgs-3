From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 18:04:16 +0000
Message-ID: <44556.rc208329836@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208329836
X-GitHub-Login: infinisil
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

Could also use this which looks a bit cleaner imo:
```nix
specs = mapAttrsToList (n: v: rec {
  name = n + ".json";
  path = if isAttrs v then pkgs.writeText name (builtins.toJSON v) else v;
}) cfg.specs;
```
