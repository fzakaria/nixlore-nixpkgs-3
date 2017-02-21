From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Tue, 21 Feb 2017 04:58:45 +0000
Message-ID: <23000.rc102132501@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925579@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r102132501
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -67,25 +76,56 @@ let
> [...]
> +    if gemAttrs.type == "path" then pathDerivation gemAttrs
> +    else buildRubyGem gemAttrs);
> +
> +  gems = lib.flip lib.mapAttrs configuredGemset (name: attrs: buildGem name attrs);
> +
> +  maybeCopyAll = main: if main == null then "" else copyIfUseGemspec main;
> +
> +  copyIfUseGemspec = { usesGemspec ? false, ...}@main:

Of course, if I'd read with a little more context...

Yes, any mainGem that has a path source is going to need everything copied in. Furthermore, because of how Bundler handles `gemspec` in the first place, the two kinds of gems are indistinguishable (Bundler parses a Gemfile/lock with `gemspec` as if it were `gem "name", :path => .`, effectively.)
