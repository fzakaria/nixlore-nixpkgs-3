From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 20:47:44 +0000
Message-ID: <48494.rc236839774@nixpkgs.nixlore.dev>
In-Reply-To: <48494.patch.c9a0018ce5c4@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.patch.c9a0018ce5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236839774
X-GitHub-Login: alyssais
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

Not sure how I feel about this… There's not necessarily any reason for the executable name to be the same as the package name. IMHO it should be explicit.
