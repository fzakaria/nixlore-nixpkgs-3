From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv-setup: Add quotes that don't do anything for consistency.
Date: Mon, 24 Jul 2017 17:31:34 +0000
Message-ID: <27614.rc129101717@nixpkgs.nixlore.dev>
In-Reply-To: <27614.rc129097424@nixpkgs.nixlore.dev>
References: <27614@nixpkgs.nixlore.dev> <27614.rc129097424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27614#discussion_r129101717
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -182,31 +182,31 @@ _addRpathPrefix() {
> [...]
> -    local fn=$1
> +    local fn="$1"
>      local fd
>      local magic
>      if ! [ -x /bin/sh ]; then return 0; fi
>      exec {fd}< "$fn"
> -    read -r -n 2 -u $fd magic
> +    read -r -n 2 -u "$fd" magic

Even before my general PR, my basic is philosophy with bash is

- `"$asdf"` is a string substitution
- `"${asdf[@]}"` is an array of strings substitution
- `$asdf` is only for intentional re-splitting, and must be paired with a comment explaining why the re-splitting is happening.

This emulates a decent language where the first two have the same syntax, and the 3rd would be a combination of that syntax with some explicit coercion / splitting syntax. 

In other words, don't forgo quoting because of a lack of deliminator in the definition. Even if that is obviously true it is still tempting fate, and per my bullets above is misleading because there is no intention of a word-splitting.
