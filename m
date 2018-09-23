From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove dead code from stdenv check-meta license logic
Date: Sun, 23 Sep 2018 17:26:54 +0000
Message-ID: <47230.rc219705575@nixpkgs.nixlore.dev>
In-Reply-To: <47230.patch.0b9d9ab25601@nixpkgs.nixlore.dev>
References: <47230@nixpkgs.nixlore.dev> <47230.patch.0b9d9ab25601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47230#discussion_r219705575
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -42,8 +42,7 @@ let
>    allowUnsupportedSystem = config.allowUnsupportedSystem or false
>      || builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
>  
> -  isUnfree = licenses: lib.lists.any (l:
> -    !l.free or true || l == "unfree" || l == "unfree-redistributable") licenses;
> +  isUnfree = licenses: lib.lists.any (l: !l.free or true) licenses;

I may be reading this incorrectly, but as far as I can tell both `unfree` and `unfreeRedistributable` have `free = false`, which means the first condition will always return true and we don't need the special casing:
https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix#L600-L608
