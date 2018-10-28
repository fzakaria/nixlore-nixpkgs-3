From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:26:49 +0000
Message-ID: <49228.rc228766139@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766139
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +        chown -R rss2email:rss2email /var/rss2email
> +      '';
> +      path = [ pkgs.system-sendmail ];
> +      serviceConfig = {
> +        ExecStart =
> +          "${cfg.package}/bin/r2e -c /var/rss2email/conf.cfg -d /var/rss2email/db.json run";
> +        User = "rss2email";
> +        PermissionsStartOnly = "true";

I think this would be a good usecase for the `RuntimeDirectory` and `DynamicUser` systemd options. Take a look at them (`man 5 systemd.exec`). And if the `db.json` file is state, you can probably use `StateDirectory`. Would simplify this service a lot.
