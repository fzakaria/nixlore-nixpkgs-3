From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Tue, 07 Jan 2020 09:41:26 +0000
Message-ID: <76857.rc363664526@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363113586@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r363664526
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

I don't understand why you have to load the modules twice. `flattenKeys` looks like a `genericClosure` to me. Something like:

```
includedKeysClosure = builtins.genericClosure {
  startSet = lib.mapAttrsToList (key: value: { inherit key value; }) keys;
  operator = {key, value}: builtins.removeAttrs value.keys disabledKeys;
};
includedModules = map (x: x.value.module) includedKeysClosure;
#                           ^ map (x: x.value) corresponds to flattenKeys keys
```
