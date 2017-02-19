From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 19:29:02 +0000
Message-ID: <23000.rc101926418@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925327@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101926418
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -46,11 +46,20 @@ let
> [...]
> -    then (builtins.any (gemGroup: builtins.any (group: group == gemGroup) groups) attrs.groups)
> -    else true
> -  ) importedGemset);
> +  platformMatches = attrs: (
> +  !(attrs ? "platforms") ||
> +    builtins.any (platform:
> +      platform.engine == ruby.rubyEngine &&
> +        (!(platform ? "version") || platform.version == ruby.version.majMin)

Certainly there'll need to be a mapping from Gemfile platform version to NixOS ruby.version.majMin. I'm not sure the two should be identical. At the moment, Bundix doesn't yet include this information in the gemset.nix (although that's what I'm up to now...) so it's not pressing.

I wonder if the best solution isn't to provide a mapping function in bunder-env itself?
