From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 06 May 2020 07:50:26 +0000
Message-ID: <76653.rc420604639@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420376730@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420376730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420604639
X-GitHub-Login: turion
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

I understood this differently. I thought it creates a file in the store somewhere with content the _string_ `"path/to/my/package.agda-lib"`. So you have a store file containing the path of a file in the user's home, but not that impure file itself. Am I wrong here?
