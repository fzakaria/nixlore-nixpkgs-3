From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 16:17:04 +0000
Message-ID: <45306.rc211322218@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211077339@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211077339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211322218
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -61,6 +88,106 @@ in
>          wantedBy = [ "default.target" ];
>        };
>      };
> +
> +    environment.etc."geoclue/geoclue.conf".text = ''
> +    # Configuration file for Geoclue

Yeah I also think this config file should be as minimal as possible, because it's not really possible to change anything in it, only add to it. The default upstream file is intended to be modified, which we can't like this

Alternatively, create a `config` option that transforms a Nix value into the config file syntax, and provide upstream defaults via `config.gnome-color-panel.allowed = mkDefault true;`. Then it's possible to override everything. I'm doing pretty much the same for https://github.com/NixOS/nixpkgs/pull/41467 (which I still need to finish)
