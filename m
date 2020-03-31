From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Tue, 31 Mar 2020 23:24:33 +0000
Message-ID: <78810.rc401271607@nixpkgs.nixlore.dev>
In-Reply-To: <78810.rc390076638@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.rc390076638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r401271607
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      # omit the organization name from package.json.
> +      if [ "$(ls ${mastodon-js-modules}/libexec/* | grep node_modules)" ]; then
> +          cp -r ${mastodon-js-modules}/libexec/*/node_modules node_modules
> +      else
> +          cp -r ${mastodon-js-modules}/libexec/*/*/node_modules node_modules
> +      fi
> +      chmod -R u+w node_modules
> +      rake assets:precompile

Thanks for the suggestion. I had to make the same change in the test which runs Mastodon's test suite.
