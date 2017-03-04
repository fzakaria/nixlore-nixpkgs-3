From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jekyll: 3.0.1 -> 3.4.1
Date: Sat, 04 Mar 2017 02:15:54 +0000
Message-ID: <23471.rc104275552@nixpkgs.nixlore.dev>
In-Reply-To: <23471.patch.212340bc6b89@nixpkgs.nixlore.dev>
References: <23471@nixpkgs.nixlore.dev> <23471.patch.212340bc6b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23471#discussion_r104275552
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -78,6 +78,13 @@ in
>          [ darwin.apple_sdk.frameworks.CoreServices ];
>    };
>  
> +  jekyll = attrs: {
> +    postInstall = ''
> +      installPath=$(cat $out/nix-support/gem-meta/install-path)
> +      sed -i $installPath/lib/jekyll/commands/new.rb -e 's@Exec.run("bundle", "install"@Exec.run("nix-shell", "-p", "bundler", "--pure", "--run", "${bundler}/bin/bundle install"@'

Ah, that's clever. I suppose there's no problem with nested nix-shell environments? (I never tried, AFAIK.)
