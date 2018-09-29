From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove dead code from stdenv check-meta license logic
Date: Sat, 29 Sep 2018 20:30:23 +0000
Message-ID: <47230.rc221439091@nixpkgs.nixlore.dev>
In-Reply-To: <47230.rc219705575@nixpkgs.nixlore.dev>
References: <47230@nixpkgs.nixlore.dev> <47230.rc219705575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47230#discussion_r221439091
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

Seems like a sensible improvement.  I did some initial searching with 

```
git grep 'license = ".*'
```

and found a few thousand packages with string licenses, but only in ~160 files.  Looks like we can fix the bulk of them by updating the Haskell and NodeJS generators to output attr licenses instead of string licenses.

As for the rest, there are quite a few that just say `"GPL"`, but not which GPL version, so it'll take some more effort than just blasting with `sed`.
