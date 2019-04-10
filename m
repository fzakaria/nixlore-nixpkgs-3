From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 10 Apr 2019 20:32:34 +0000
Message-ID: <59211.rc274143546@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc273595576@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc273595576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r274143546
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,48 @@
> [...]
> +        User = "mautrix-whatsapp";
> +        WorkingDirectory = /var/lib/mautrix-whatsapp;
> +        ExecStart = "${pkg.mautrix-whatsapp}/bin/mautrix-whatsapp -c ${pkgs.writeText "mwa-config.yaml" cfg.config}";
> +        Restart = "on-failure";
> +      };
> +
> +      users.users.mautrix-whatsapp = {
> +        uid = config.ids.uids.mautrix-whatsapp;

I already heard about DynamicUser but how can I implement this ? Some docs somewhere ? (I didn't found yet)
