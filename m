From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io: git-2015-11-09 -> 1.0.0
Date: Sat, 17 Sep 2016 20:38:06 +0000
Message-ID: <18697.rc79291535@nixpkgs.nixlore.dev>
In-Reply-To: <18697.patch.983f6819c7d0@nixpkgs.nixlore.dev>
References: <18697@nixpkgs.nixlore.dev> <18697.patch.983f6819c7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18697#discussion_r79291535
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pump.io/generate.sh b/pkgs/servers/web-apps/pump.io/generate.sh
> @@ -0,0 +1,29 @@
> [...]
> +          -s '*' -i databank-mongodb   \
> +          -s '*' -i databank-redis     \
> +          -s '*' -i databank-memcached \
> +          -s '*' -i databank-lrucache  \
> +          -p | sed 's=\\/=/=g' > full-package.json
> +
> +node2nix --input full-package.json --composition composition.nix
> +

@rvl Can you add an additional parameter to node2nix?

Changing the invocation to this:

``` bash
node2nix --input full-package.json --composition composition.nix --node-env ../../../development/node-packages/node-env.nix
```

makes it possible to reuse node-env from the NPM package set preventing a duplicate copy.
