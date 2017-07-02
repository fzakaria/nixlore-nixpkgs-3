From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Sun, 02 Jul 2017 20:19:23 +0000
Message-ID: <27024.rc125191508@nixpkgs.nixlore.dev>
In-Reply-To: <27024.patch.19cd9f557fa5@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev> <27024.patch.19cd9f557fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#discussion_r125191508
X-GitHub-Login: joachifm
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

I'm unfamiliar with ruby packaging, but is there no fixup phase? By listing the phases you're disabling lots of potentially useful logic.
