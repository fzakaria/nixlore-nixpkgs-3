From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 06 May 2020 15:33:15 +0000
Message-ID: <76653.rc420887016@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420376730@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420376730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420887016
X-GitHub-Login: veprbl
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

> I understood this differently. I thought it creates a file in the store somewhere with content the _string_ `"path/to/my/package.agda-lib"`. So you have a store file containing the path of a file in the user's home, but not that impure file itself. Am I wrong here?

I believe, you are not wrong here in the sense that there is not a one single clear definition of what "pure" with respect to software should mean. This has to do with where you put the boundary between pure bits and impure external world. We, generally, do want to build everything in pure environments, with exceptions when we have to make a *compromise* and settle for impure builds (e.g. due to limited computing resources).

> After all it's also common to specify a secret key file that is not in the store, and if you break that file your installation is broken.

This is a bad example. The reason why secrets don't go to the store is because the store is currently world-readable. Putting them outside of the store is a workaround to a long standing issue https://github.com/NixOS/nix/issues/8.

> Or else, many programs look for user settings in `~/.foo`. NixOS doesn't make any effort to "fix" that by forcing the program to look for a setting exclusively in the store. It's the same here, with the difference that you can specify that path.

And some people see this as an issue. I think, https://github.com/rycee/home-manager is there to address this.
