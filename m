From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods-beta: init at 1.7.0.beta.3
Date: Wed, 17 Apr 2019 03:49:30 +0000
Message-ID: <59252.rc276070245@nixpkgs.nixlore.dev>
In-Reply-To: <59252.rc274854529@nixpkgs.nixlore.dev>
References: <59252@nixpkgs.nixlore.dev> <59252.rc274854529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59252#discussion_r276070245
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

Huh. I just tested again to make sure and it actually seems like it's working now. I don't know what I did wrong before, since I double-checked my work last time, but if it really does work, I'll update this script to use that.
