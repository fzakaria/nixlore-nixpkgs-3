From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 22:39:00 +0000
Message-ID: <76653.rc420448407@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420376730@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420376730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420448407
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,85 @@
> [...]
> +```
> +
> +If you want to use a library in your home directory (for instance if it doesn't have a nix derivation or is a development version) then an attribute set can be passed into `agda.withPackages` with the following arguments:
> +
> +```
> +agda.withPackages {
> +  pkgs = [ agda.standard-library ];
> +  homeLibraries = "path/to/my/package.agda-lib";

I'm starting to think this isn't needed. An alternative is overriding the source for the package with the a local checkout in home (which has already been built). This has pretty much the same effect
