From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:08:21 +0000
Message-ID: <566475.rc4103471024@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.d1c3952d1327@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.d1c3952d1327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103471024
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925100821.46OoTDxKGjiAg09x0YRNmmjcNDYF6n8CayODOs8_5VA@z>

> diff --git a/pkgs/development/python-modules/gramps-object-query-language/default.nix b/pkgs/development/python-modules/gramps-object-query-language/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gramps_object_query_language" ];
> +
> +  meta = {
> +    description = "Gramps query language and compiler to SQL for gramps-web-api";
> +    homepage = "https://github.com/dsblank/gramps-object-query-language";
> +    changelog = "https://github.com/dsblank/gramps-object-query-language/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/dsblank/gramps-object-query-language/releases/tag/${finalAttrs.src.tag}";
```
