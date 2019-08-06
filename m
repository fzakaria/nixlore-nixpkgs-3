From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton: 6.2 -> 7
Date: Tue, 06 Aug 2019 23:14:52 +0000
Message-ID: <65090.rc311313235@nixpkgs.nixlore.dev>
In-Reply-To: <65090.patch.23ae47a2d040@nixpkgs.nixlore.dev>
References: <65090@nixpkgs.nixlore.dev> <65090.patch.23ae47a2d040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65090#discussion_r311313235
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
> @@ -236,30 +214,56 @@ in {
> [...]
> -      '';
> +    settings = let
> +      configTypes = with types; either bool (either int (either float str));
> +      # types.loaOf converts lists to sets
> +      loaOf = t: with types; either (listOf t) (attrsOf t);
> +    in mkOption {
> +      type = loaOf (types.either configTypes (loaOf (types.either configTypes (loaOf configTypes))));
> +      default = {};

Should `settings` contain an example like `extraOptions` did?

Something like:
```nix
''
  {
    unredir-if-possible = true;
    dbe = true;
  };
''
```
