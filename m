From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Mon, 10 Feb 2020 19:58:32 +0000
Message-ID: <79171.rc377284330@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r377284330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11463,7 +11463,14 @@ in
> [...]
> +  gettext-tools = callPackages ../development/tools/gettext-tools { };
> +
> +  gettext-runtime = callPackages ../development/libraries/gettext-runtime { };
> +
> +  libtextstyle = callPackage ../development/libraries/libtextstyle { };
> +
> +  # Ease transition between one-package gettext to split packages (tools - runtime)
> +  gettext = gettext-runtime;

This is the most common use case.

```suggestion
  gettext = gettext-tools;
```
