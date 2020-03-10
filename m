From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Tue, 10 Mar 2020 03:28:08 +0000
Message-ID: <78810.rc390076638@nixpkgs.nixlore.dev>
In-Reply-To: <78810.patch.fe73376fcfe2@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.patch.fe73376fcfe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r390076638
X-GitHub-Login: ashkitten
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

```suggestion
      rake webpacker:compile
```

doesn't try to run `yarn install`
