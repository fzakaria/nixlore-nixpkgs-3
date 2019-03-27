From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailcatcher: init module for existing package
Date: Wed, 27 Mar 2019 13:13:10 +0000
Message-ID: <58432.rc269552896@nixpkgs.nixlore.dev>
In-Reply-To: <58432.rc269547753@nixpkgs.nixlore.dev>
References: <58432@nixpkgs.nixlore.dev> <58432.rc269547753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58432#discussion_r269552896
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailcatcher.nix b/nixos/modules/services/mail/mailcatcher.nix
> @@ -0,0 +1,65 @@
> [...]
> +      serviceConfig = {
> +        User = "mailcatcher";
> +        Restart = "always";
> +        ExecStart = "${pkgs.mailcatcher}/bin/mailcatcher --foreground --no-quit --http-ip ${cfg.http.ip} --http-port ${toString cfg.http.port} --smtp-ip ${cfg.smtp.ip} --smtp-port ${toString cfg.smtp.port}";
> +      };
> +    };
> +
> +    users.users.mailcatcher = {

@Ma27 totally slipped my mind! Thank you for reminding me!
