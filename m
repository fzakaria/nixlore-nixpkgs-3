From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods-beta: init at 1.7.0.beta.3
Date: Tue, 16 Apr 2019 13:12:53 +0000
Message-ID: <59252.rc275788386@nixpkgs.nixlore.dev>
In-Reply-To: <59252.rc274854529@nixpkgs.nixlore.dev>
References: <59252@nixpkgs.nixlore.dev> <59252.rc274854529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59252#discussion_r275788386
X-GitHub-Login: alyssais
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

Grr, okay. If you open a Bundler bug and add it to the comment, I'm happy to merge this.
