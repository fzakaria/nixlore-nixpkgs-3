From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland: migrate alias to aliases.nix and update callers
Date: Thu, 24 Dec 2026 16:44:28 +0000
Message-ID: <606384.rc5048375151@nixpkgs.nixlore.dev>
In-Reply-To: <606384.patch.7ebb1715cb12@nixpkgs.nixlore.dev>
References: <606384@nixpkgs.nixlore.dev> <606384.patch.7ebb1715cb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384#discussion_r5048375151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224164428.sq3BwzOlborOcdt_tzEY7YlIH-ZnMrDC_O8-idtW0PM@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2511,6 +2511,7 @@ mapAliases {
>    recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
>    recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
>    redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
> +  redland = librdf_redland; # Added 2018-04-25

I don't think having this as an alias instead improves the situation about the naming here at all.

It seems to me like the 3 related packages should instead be renamed - either consistently to their `libxxx` names or consistently to how upstream calls them: redland, ..., ....
