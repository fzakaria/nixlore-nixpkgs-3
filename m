From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Tue, 07 Apr 2020 13:45:58 +0000
Message-ID: <84122.rc404821019@nixpkgs.nixlore.dev>
In-Reply-To: <84122.rc402734641@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev> <84122.rc402734641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r404821019
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -62,10 +63,10 @@ rec {
> [...]
> -  mkKeyValueDefault = {
> -    mkValueString ? mkValueStringDefault {}
> -  }: sep: k: v:
> -    "${libStr.escape [sep] k}${sep}${mkValueString v}";
> +  mkKeyValueDefault =
> +    { mkValueString ? mkValueStringDefault { }
> +    }: sep: k: v:
> +      "${libStr.escape [ sep ] k}${sep}${mkValueString v}";

newline before `{` is correct. And the string interpolation doesn't get indented.
