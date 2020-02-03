From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Mon, 03 Feb 2020 18:34:57 +0000
Message-ID: <79155.rc374268753@nixpkgs.nixlore.dev>
In-Reply-To: <79155@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#discussion_r374268753
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icepeak/default.nix b/pkgs/servers/icepeak/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +      owner  = "channable";
> +      repo   = "icepeak";
> +      rev    = "v0.7.0";
> +      sha256 = "1f9y4cjkwwc5r7wjmbnwnif7qfc3nxkgvrg361scjcsb55d777sl";
> +    };
> +
> +    # icepeak itself is built with Nix, so we can use callPackage here
> +    icepeak = callPackage "${src}/server" {};

this doesn't work
```
cannot import '/nix/store/p4gzy8wbc92cmj0q1r10ksaws9w9nh4f-source/server', since path '/nix/store/mw17npnlqsmfbwbcm512km0wck900b5w-source.drv' is not valid, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/lib/customisation.nix:119:45
```
Also, having a default.nix in a repo is fine, but the responsibility for knowing how to build a package in nixpkgs should be nixpkgs, not deferred to the package. (personal opinion)

@Infinisil  opionion?
