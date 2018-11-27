From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 21:22:45 +0000
Message-ID: <48494.rc236851327@nixpkgs.nixlore.dev>
In-Reply-To: <48494.rc236839774@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.rc236839774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236851327
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -15,7 +15,7 @@
>    # gemdir is the location of the Gemfile{,.lock} and gemset.nix; usually ./.
>  , gemdir
>    # Exes is the list of executables provided by the gems in the Gemfile
> -, exes ? []
> +, exes ? [ pname ]

As long as the build fails if it's not the case it should be alright. But yeah, one more heuristic.
