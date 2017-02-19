From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 19:44:17 +0000
Message-ID: <23000.rc101926762@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925457@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101926762
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -67,25 +76,54 @@ let
> [...]
> +    cp ${gemfile'} $out/Gemfile || ls -l $out/Gemfile
> +    cp ${lockfile'} $out/Gemfile.lock || ls -l $out/Gemfile.lock
>    '';
>  
>    envPaths = lib.attrValues gems ++ lib.optional (!hasBundler) bundler;
>  
> -  binPaths = if mainGem != null then [ mainGem ] else envPaths;
> +  binPaths = if mainGem != null then [ mainGem ] ++ envPaths else envPaths;

The summary is: I think the requirements here are ambiguous and I needed this interpretation.

My primary motivation here has been in cases where I'm developing a gem or ruby app, and so I want to use bundlerEnv in shell.nix. In that case, the Gemfile often includes a bunch of gems that are incltuded for use in development - and if there's an executable in the main gem, I want to be able to run it as well.

This may be in tension with the case where we're installing a ruby app with nix-env, so we don't want to pull in e.g. rspec as a executable. (As an aside, IMO if you're distrubing a ruby executable, then you distribute a gem, so nixpkgs should use buildRubyGem... but that's not even 100% from a ruby-community standpoint.)

I haven't confirmed this, but there's also the significant use case of shipping Rails apps, and they absolutely assume a git repo checked out and bundled in place, so there's definitely a use case for bundlerEnv for applications and therefore avoiding collisions with rspec. That said though, those rails apps will have bin directories with the same set of names...

The upshot is probably that the conditional here shouldn't be "mainGem != null" - but I don't know what the conditional should be.
