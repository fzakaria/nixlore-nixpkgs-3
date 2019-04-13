From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods-beta: init at 1.7.0.beta.3
Date: Sat, 13 Apr 2019 05:30:42 +0000
Message-ID: <59252.rc275105506@nixpkgs.nixlore.dev>
In-Reply-To: <59252.rc274854529@nixpkgs.nixlore.dev>
References: <59252@nixpkgs.nixlore.dev> <59252.rc274854529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59252#discussion_r275105506
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/cocoapods/update b/pkgs/development/mobile/cocoapods/update
> @@ -1,11 +1,15 @@
> [...]
> -rm -f Gemfile.lock
> -bundler package --path "$BUNDIX_CACHE"
> -bundix --bundle-pack-path="$BUNDIX_CACHE"
> -
> -rm -rf "$BUNDIX_CACHE"
> -rm -rf .bundle
> +bundler lock --update
> +# For some reson `bundler lock` doesn't take a `--gemfile` flag

I just tested, looks like the answer is "no". I have to delete Gemfile-beta.lock first as apparently `bundler lock --update` won't backdate a lockfile despite the documentation claiming that flag makes it ignore the current lockfile (🤦🏻‍♀️) but after doing that, passing `env BUNDLE_GEMFILE=Gemfile-beta bundler lock --update --lockfile=Gemfile-beta.lock`  produces a lockfile that's clearly coming from `Gemfile`.
