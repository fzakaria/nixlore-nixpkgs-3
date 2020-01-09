From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Thu, 09 Jan 2020 15:16:50 +0000
Message-ID: <76857.rc364795054@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc364627399@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc364627399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r364795054
X-GitHub-Login: roberth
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

`std::lower_bound` is in fact a binary search. See the docs and impl references on https://en.cppreference.com/w/cpp/algorithm/lower_bound
