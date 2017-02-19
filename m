From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 19:33:55 +0000
Message-ID: <23000.rc101926530@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925503@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101926530
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -67,25 +76,54 @@ let
> [...]
> +      gemAttrs = ((removeAttrs attrs ["source"]) // attrs.source // {
> +        inherit ruby;
> +        gemName = name;
> +        gemPath = map (gemName: gems."${gemName}") (attrs.dependencies or []);
> +      });
> +    in
> +    if gemAttrs.type == "path" then pathDerivation gemAttrs
> +    else buildRubyGem gemAttrs);

I debated that. I'm still soft on my understanding of how path-gems should get handled, which led me to hedge a little.
