From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Sun, 05 Jan 2020 21:03:52 +0000
Message-ID: <76857.rc363116786@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363113586@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r363116786
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,31 +90,70 @@ rec {
> [...]
> -        if isAttrs x || isFunction x then
> -          let key = "${parentKey}:anon-${toString n}"; in
> -          unifyModuleSyntax file key (applyIfFunction key x args)
> -        else
> -          let file = toString x; key = toString x; in
> -          unifyModuleSyntax file key (applyIfFunction key (import x) args));
> -    in
> -      builtins.genericClosure {

Yes, it will still need two passes, one to gather the `disabledModules` and then another to compute the (smaller) closure.

My suggestion only optimizes roughly the `flattenKeys` code.
