From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Add PHP section to index
Date: Fri, 01 May 2020 18:35:04 +0000
Message-ID: <86401.rc418676795@nixpkgs.nixlore.dev>
In-Reply-To: <86401.rc418662428@nixpkgs.nixlore.dev>
References: <86401@nixpkgs.nixlore.dev> <86401.rc418662428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86401#discussion_r418676795
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -119,3 +119,20 @@ with the extensions `imagick` and `opcache` enabled:
> [...]
> +A common case of that is the `composer` package since a project may
> +depend on certain extensions and then `composer` won't work very well
> +for that project unless it has those extensions loaded.
> +
> +Example of building `composer` with extra extensions added:
> +```nix
> +(php.withExtensions ({all, enabled }:
> +  enabled ++ (with all; [ imagick redis ]))

Updated :)
