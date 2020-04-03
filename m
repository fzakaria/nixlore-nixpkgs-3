From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:51:00 +0000
Message-ID: <84122.rc402735461@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402735461
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -106,25 +109,26 @@ rec {
> [...]
> +      # apply transformations (e.g. escapes) to section names
> +      mkSectionName ? (name: libStr.escape [ "[" "]" ] name)
> +    , # format a setting line from key and value
> +      mkKeyValue ? mkKeyValueDefault { } "="
> +    , # allow lists as values for duplicate keys
> +      listsAsDuplicateKeys ? false
> +    }: attrsOfAttrs:
> +      let

function body should stay on the same level.
