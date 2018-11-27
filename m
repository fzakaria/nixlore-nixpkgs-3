From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 20:05:24 +0000
Message-ID: <48494.rc236826334@nixpkgs.nixlore.dev>
In-Reply-To: <48494.r178983066@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.r178983066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236826334
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcpretty/update b/pkgs/development/tools/xcpretty/update
> @@ -0,0 +1,10 @@
> [...]
> +
> +rm Gemfile.lock
> +bundler install
> +bundix
> +
> +if [ "clean" == "$1" ]; then
> +  rm -r ~/.gem
> +fi

You shouldn't need this if you're building with Bundix.
