From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: enhances separatedString's description.
Date: Fri, 12 Oct 2018 13:52:48 +0000
Message-ID: <48251.rc224791321@nixpkgs.nixlore.dev>
In-Reply-To: <48251.rc224661500@nixpkgs.nixlore.dev>
References: <48251@nixpkgs.nixlore.dev> <48251.rc224661500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48251#discussion_r224791321
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -194,7 +194,10 @@ rec {
>      # separator between the values).
>      separatedString = sep: mkOptionType rec {
>        name = "separatedString";
> -      description = "string";
> +      description = if sep == ""
> +        then "string" # for types.string.

I know the description for `types.string` is misleading: I do not know what it should be. I'm thinking "String concatenated with ''" is too clunky. Maybe "Concatenated string" would be better.

The separator is JSON-encoded, which also adds quotes around the string.

(nix-repl adds more escaping)

```
nix-repl> builtins.toJSON ""
"\"\""
nix-repl> builtins.toJSON "\n"
"\"\\n\""
```
