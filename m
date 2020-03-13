From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 11:41:50 +0000
Message-ID: <82461.rc392178439@nixpkgs.nixlore.dev>
In-Reply-To: <82461.patch.124cccbe3b63@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.patch.124cccbe3b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392178439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -195,11 +195,9 @@ rec {
> [...]
> -      let
> -        escaped = lib.strings.escapeNixString part;
> -      in if escaped == "\"${part}\""
> -         then part
> -         else escaped;
> +    # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
> +    if builtins.match "[a-zA-Z_][a-zA-Z0-9_'-]*" part != null
> +    then part else lib.strings.escapeNixString part;

This should be renamed to `escapeNixIdentifier` and moved to `lib.strings`.
