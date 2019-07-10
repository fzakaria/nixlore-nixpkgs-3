From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 10 Jul 2019 11:37:52 +0000
Message-ID: <63589.rc302019018@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc302016376@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc302016376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r302019018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,145 @@
> [...]
> +          List of Systemd services to require and await for when starting the application service.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = let
> +    dataDir = "/var/lib/mautrix-telegram";

There's generally very little value to be gained by making this configurable. It especially complicates the module because systemd's convenient `StateDirectory` can't be used anymore.
