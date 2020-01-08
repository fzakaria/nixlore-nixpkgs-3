From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Wed, 08 Jan 2020 22:35:02 +0000
Message-ID: <76857.rc364477388@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363113586@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r364477388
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

Yup that's better:

| Approach | N | min | max | mean | sd | sderr |
| --- | --- | --- | --- | --- | --- | --- |
| Before PR | 9 | 264.469 | 272.741 | 268.26 | 2.83212 | 0.944039 |
| Current PR | 9 | 270.456 | 281.266 | 275.199 | 3.39928 | 1.13309 |
| Alternative | 9 | 264.811 | 278.93 | 272.494 | 3.96077 | 1.32026 |
