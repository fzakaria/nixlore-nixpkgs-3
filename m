From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Thu, 23 Mar 2017 16:39:25 +0000
Message-ID: <23000.rc107719568@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925457@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r107719568
X-GitHub-Login: zimbatm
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

Yeah we shouldn't link any binaries unless they are part of the main gem.

There is a bit of transition issue because the `pname` attribute wasn't there initially so it was not possible to know what was the main gem.
