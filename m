From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Thu, 09 Jan 2020 16:16:40 +0000
Message-ID: <76857.rc364830278@nixpkgs.nixlore.dev>
In-Reply-To: <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r364830278
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,31 +90,76 @@ rec {
> [...]
> -     disabledKeys = map moduleKey (concatMap (m: m.disabledModules) modules);
> -   in
> -     filter (m: !(elem m.key disabledKeys)) modules;
> +      # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
> +      loadModule = args: fallbackFile: fallbackKey: m:
> +        if isFunction m || isAttrs m then
> +          unifyModuleSyntax fallbackFile fallbackKey (applyIfFunction fallbackKey m args)
> +        else loadModule args (toString m) (toString m) (import m);

This allows a module file to consist of a path to be imported. That doesn't seem very useful, yet introduces infinite recursion as a failure mode here. Calling `unifyModuleSyntax` directly doesn't seem so bad.
