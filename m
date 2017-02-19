From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 18:50:28 +0000
Message-ID: <23000.rc101925457@nixpkgs.nixlore.dev>
In-Reply-To: <23000.patch.7f6e8a1cd529@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.patch.7f6e8a1cd529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101925457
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

can you explain the reasoning behind that change?
