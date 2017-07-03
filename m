From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Mon, 03 Jul 2017 08:44:40 +0000
Message-ID: <27024.rc125236878@nixpkgs.nixlore.dev>
In-Reply-To: <27024.rc125191508@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev> <27024.rc125191508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#discussion_r125236878
X-GitHub-Login: Mic92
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

not exposing `bundlerEnv` directly is best practice for ruby applications.
