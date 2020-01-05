From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Sun, 05 Jan 2020 20:51:00 +0000
Message-ID: <76857.rc363116129@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363113586@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r363116129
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

I don't think deduplication was the only reason to use `genericClosure`.
In both the old and the new implementation, we can rely on computing the `disabledKeys` once. 

The old implementation applied `disabledKeys` too late; after forgetting the import graph by computing the closure.

Your new code uses `disabledModules` during the closure computation (`flattenKeys`).
This seems to be equivalent applying `disabledKeys` *before* the closure computation. If I understand correctly, what we want is the `closure of ( imports minus disabled )`, rather than `( closure of imports ) minus disabled`.

So it seems like `genericClosure` can actually be used in your new code, by filtering out disabled modules in the `operator`.

If I got this completely wrong, please clarify how it should be decided that a module is disabled or not depending on how many times it occurs.
