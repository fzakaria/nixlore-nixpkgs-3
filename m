From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Sun, 05 Jan 2020 21:41:27 +0000
Message-ID: <76857.rc363118896@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363113586@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r363118896
X-GitHub-Login: infinisil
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

Oh I see, hmm that might work, though I think it would require loading all files twice. I might give that a try though.
