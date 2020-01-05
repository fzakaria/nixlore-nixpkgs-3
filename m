From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Sun, 05 Jan 2020 17:03:54 +0000
Message-ID: <76857.rc363105280@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc363084349@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc363084349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r363105280
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,31 +90,70 @@ rec {
> [...]
> +        let
> +          moduleKey = m: if isString m then toString modulesPath + "/" + m else toString m;
> +          disabledKeys = map moduleKey disabled;
> +          # Takes a recursive `keys` set as described in collectStructuredModules and flattens
> +          # it out to a direct `key -> module` mapping while also filtering disabled
> +          # keys
> +          flattenKeys = keys:
> +            let included = filterAttrs (key: value: ! elem key disabledKeys) keys;

Ah nice, didn't even occur to me
