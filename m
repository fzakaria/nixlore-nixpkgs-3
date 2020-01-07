From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Tue, 07 Jan 2020 03:31:37 +0000
Message-ID: <76857.rc363578989@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363113586@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r363578989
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

Stats for the two approaches

| Approach | N | min | max | mean | stddev | sderr |
| --- | --- | --- | --- | --- | --- | --- |
| Current | 9 | 289.838 | 302.766 | 295.92 | 3.80687 | 1.26896 |
| `genericClosure` | 9 | 290.656 | 306.213 | 298.174 | 4.72164 | 1.57388 |

Sooo it doesn't seem to matter much, but the current one is slightly better on average. Also it's much nicer: Less duplicated code, doesn't import files twice, does a single reading of the structure.
