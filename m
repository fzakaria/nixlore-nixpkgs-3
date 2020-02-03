From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Mon, 03 Feb 2020 19:35:04 +0000
Message-ID: <79155.rc374298133@nixpkgs.nixlore.dev>
In-Reply-To: <79155.rc374268753@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev> <79155.rc374268753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#discussion_r374298133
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

correct, but the main difference is that make is dumb, it will just make assumptions about the commands that can be executed, and as part of our packaging, we just fulfill those assumptions.

delegating the construction of the nix expression to the package creates the scenario where the package is making assumptions about what's contained in nixpkgs, and nixpkgs is making some assumptions about what it needs to provide for the package. Which blurs the lines of responsibility.

Furthermore, nixpkgs has many treewide changes, and if we wanted to do something like fix some flags or metadata, then we would need to open a PR against your repo, then update the src in nixpkgs, which doesn't seem right.
