From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 22:54:27 +0000
Message-ID: <23000.rc101931433@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925579@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101931433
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

Re-reading this, I actually think that assumption is likely to be wrong - at least in my experience it would be. I've most needed to use the Gemfile `:path => ...` syntax when I've had two gems that were tightly coupled (e.g. rspec plugins) and needed to get them to "meet in the middle" on some issue.

However, in a "production" situation, `path` gems being siblings in a git repo is a very fair assumption.
