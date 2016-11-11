From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Fri, 11 Nov 2016 10:34:48 +0000
Message-ID: <20128.rc87567908@nixpkgs.nixlore.dev>
In-Reply-To: <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.patch.f7c097556ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r87567908
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/stanchion.nix b/nixos/modules/services/databases/stanchion.nix
> @@ -0,0 +1,151 @@
> [...]
> +    '';
> +    environment.etc."stanchion/stanchion.conf".text = ''
> +      listener = ${cfg.listener}
> +
> +      riak_host = ${cfg.riakHost}
> +
> +      ${ if cfg.adminKey != "" then "" else "#" } admin.key=${ if cfg.adminKey != "" then cfg.adminKey else "" }
> +      ${ if cfg.adminSecret != "" then "" else "#" } admin.secret=${if cfg.          adminSecret != "" then cfg.adminSecret else "" }

this probably looks a bit nicer with `lib.optionalString`
