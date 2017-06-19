From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 17:37:21 +0000
Message-ID: <26668.rc122773713@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.7797e1a1dda6@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.7797e1a1dda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122773713
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -44,22 +45,26 @@ rec {
> [...]
>      };
>  
> -    # Other Beam languages.
> -    elixir = callPackage ../development/interpreters/elixir { debugInfo = true; };
> -    lfe = callPackage ../development/interpreters/lfe { };
> +    # Other Beam languages. These are built with `beam.interpreters.erlang`. To
> +    # access for example elixir built with different version of Erlang, use
> +    # `beam.packages.erlangR19.elixir`.

nice!
