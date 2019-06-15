From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Sat, 15 Jun 2019 20:26:19 +0000
Message-ID: <63103.rc294058620@nixpkgs.nixlore.dev>
In-Reply-To: <63103.rc293718898@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev> <63103.rc293718898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#discussion_r294058620
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -318,7 +318,7 @@ rec {
>              def;
>          attrOnly = attrsOf elemType;
>        in mkOptionType rec {
> -        name = "loaOf";
> +        name = builtins.trace "types.loaOf is deprecated; use types.attrsOf instead" "loaOf";

I took me a while but I think this should do it:
```
trace: warning: In file <nixpkgs/nixos/modules/services/misc/nix-daemon.nix>
a list is being assigned to the option config.users.users.
This will soon be an error as type loaOf is deprecated.
See https://git.io/fj2zm for more information.
Do
  users.users =
    { nixbld1 = {...}; nixbld2 = {...}; nixbld3 = {...}; ...}
instead of
  users.users =
    [ { name = "nixbld1"; ...} { name = "nixbld2"; ...} { name = "nixbld3"; ...} ...]
```
