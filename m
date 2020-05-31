From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.clean-css: rename to clean-css-cli
Date: Sun, 31 May 2020 08:23:39 +0000
Message-ID: <84577.rc432922710@nixpkgs.nixlore.dev>
In-Reply-To: <84577.rc432921677@nixpkgs.nixlore.dev>
References: <84577@nixpkgs.nixlore.dev> <84577.rc432921677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84577#discussion_r432922710
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -53570,21 +53570,34 @@ in
> [...]
> +      sources."wrappy-1.0.2"
>      ];
>      buildInputs = globalBuildInputs;
>      meta = {
> -      description = "A well-tested CSS minifier";
> -      homepage = https://github.com/jakubpawlowicz/clean-css;
> +      description = "A command-line interface to clean-css CSS optimization library";
> +      homepage = "https://github.com/jakubpawlowicz/clean-css-cli#readme";

@prusnak I didn't write this PR by hand - I ran `./generate.sh` after changing `clean-css` to `clean-css-cli` and I cherry-picked this change. This `#readme` is how upstream declares it in their `package.json`, just as all other meta info was taken from there.
