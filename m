From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 18:23:27 +0000
Message-ID: <53300.rc246489495@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc246448217@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc246448217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246489495
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
> @@ -1,79 +1,70 @@
> [...]
> +
> +      The builders for engines and mods allow to delay specifying the name,
> +      by returning a function that expects a name, which we use, in this case,
> +      to base the name on the attribute name instead, preventing the need to specify the name twice
> +      if the attribute name and engine/mod name are equal.
> +  */
> +  callWithName = name: value: if builtins.isFunction value then value name else value;
> +  buildOpenRASet = f: args: pkgs.recurseIntoAttrs (builtins.mapAttrs callWithName (f ({

Yes. Judging by release notes you are right about NixOS version. However, nixpkgs must evaluate on Nix as old as 2.0 as stated by current https://github.com/NixOS/nixpkgs/blob/master/lib/minver.nix
