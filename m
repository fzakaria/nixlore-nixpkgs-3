From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 05:01:56 +0000
Message-ID: <84122.rc402738069@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402738069
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -588,11 +595,12 @@ rec {
> [...]
> -    genList
> -      (n: elemAt list (n + start))
> -      (if start >= len then 0
> -       else if start + count > len then len - start
> -       else count);
> +      genList
> +        (n: elemAt list (n + start))
> +        (

~This shouldn't be expanded.~

This get expanded so `if ... then ... else` aligned each other with 2 space indentation.
