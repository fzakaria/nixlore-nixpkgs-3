From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Mon, 03 Jul 2017 06:32:32 +0000
Message-ID: <27024.rc125217249@nixpkgs.nixlore.dev>
In-Reply-To: <27024.rc125191508@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev> <27024.rc125191508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#discussion_r125217249
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/mailcatcher/default.nix b/pkgs/development/web/mailcatcher/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit ruby;
> +
> +    gemdir = ./.;
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  phases = ["installPhase"];

The actual ruby packaging work is done by bundlerEnv, the wrapper is needed to avoid exposing `bundler`, `thin` and `rackup` to the user.
I applied the reasoning found here: http://blog.arkency.com/2016/04/packaging-ruby-programs-in-nixos/
