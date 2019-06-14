From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Fri, 14 Jun 2019 08:57:34 +0000
Message-ID: <63103.rc293718898@nixpkgs.nixlore.dev>
In-Reply-To: <63103.patch.03309899eb41@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev> <63103.patch.03309899eb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#discussion_r293718898
X-GitHub-Login: infinisil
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

Yeah this isn't what we need. The warning needs to go in the `merge` function. There one has access to all definitions, which can then be filtered to lists only, and for each of them one can print a warning as I showed in my comment. would be even neater to include the file and line where the user needs to do this change.

I generally think our error messages suck too much. It's not too difficult to make them better, especially with all the info the module system gives access to.
