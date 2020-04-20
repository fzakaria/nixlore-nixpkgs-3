From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Apr 2020 18:41:36 +0000
Message-ID: <76653.rc411605650@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc411421034@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc411421034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r411605650
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,80 @@
> [...]
> +```
> +
> +If you want to use a library in your home directory (for instance if it doesn't have a nix derivation or is a development version) then an attribute set can be passed into `agda.withPackages` with the following arguments:
> +
> +```
> +agda.withPackages {
> +  pkgs = [ agda.standard-library ];
> +  homeLibraries = "path/to/my/package.agda-lib";

> Yes, tbh I'm not sure how to fix this. We could set --local-interfaces everywhere (i.e even when building libraries)

I think that's a fair workaround. After all, from what you said I get the impression that this `_build` directory is a fairly new feature, so it's ok to not immediately support it.
