From: "rkrzr" <rkrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Tue, 04 Feb 2020 09:53:48 +0000
Message-ID: <79155.rc374571289@nixpkgs.nixlore.dev>
In-Reply-To: <79155.rc374268753@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev> <79155.rc374268753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#discussion_r374571289
X-GitHub-Login: rkrzr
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

Ah okay, that makes sense. I'll update the PR to not depend on an external Nix file. Thanks for the explanation!
