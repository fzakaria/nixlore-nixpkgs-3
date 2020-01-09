From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Thu, 09 Jan 2020 15:09:42 +0000
Message-ID: <76857.rc364790721@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc364627399@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc364627399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r364790721
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,31 +90,76 @@ rec {
> [...]
> +      #
> +      # Filters a structure as emitted by collectStructuredModules by removing all disabled
> +      # modules recursively. It returns the final list of unique-by-key modules
> +      filterModules = modulesPath: { disabled, modules }:
> +        let
> +          moduleKey = m: if isString m then toString modulesPath + "/" + m else toString m;
> +          disabledKeys = map moduleKey disabled;
> +          keyFilter = filter (attrs: ! elem attrs.key disabledKeys);

I believe it shouldn't get slower, because `disabledKeys ? ${attrs.key}` seems to be linear in `disabledKeys`.. See https://github.com/NixOS/nix/blob/04bbfa692f4ac506a74ae372eca486bd9b56de77/src/libexpr/attr-set.hh#L67-L73

So the `elem` (also a primop) essentially implements `?` but for a list.
