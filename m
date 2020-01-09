From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Thu, 09 Jan 2020 15:40:21 +0000
Message-ID: <76857.rc364809032@nixpkgs.nixlore.dev>
In-Reply-To: <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r364809032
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
> +          disabledKeys = listToAttrs (map (k: nameValuePair (moduleKey k) null) disabled);
> +          keyFilter = filter (attrs: ! disabledKeys ? ${attrs.key});

@roberth Now doing this. Was able to confirm slight memory decrease with this approach for ~25 disabled modules
