From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 11 Apr 2019 08:17:38 +0000
Message-ID: <59211.rc274308245@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc273595576@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc273595576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r274308245
X-GitHub-Login: Ma27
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

A fairly detailed explanation can be found in Lennart's blog: http://0pointer.net/blog/dynamic-users-with-systemd.html

Also, when you grep over `nixpkgs`, you'll probably find several modules that use `DynamicUser` already, so you have some real-world examples as well :)
