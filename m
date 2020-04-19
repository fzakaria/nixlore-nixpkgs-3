From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Sun, 19 Apr 2020 09:59:44 +0000
Message-ID: <82753.rc410867618@nixpkgs.nixlore.dev>
In-Reply-To: <82753.patch.fc4d6f4215b5@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.patch.fc4d6f4215b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r410867618
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,171 @@
> [...]
> +          encryption = "tls";
> +          username = "engelsystem@example.com";
> +          password._secret = "/var/keys/engelsystem/mail";
> +        };
> +        autoarrive = true;
> +        min_password_length = 6;
> +        default_locale = "de_DE";
> +      };

I would suggest the following, which includes an example of external database configuration, fixes the `maintenance` option, and includes an smtp `host` and `port`.
```suggestion
      example = {
        maintenance = false;
        database = {
          host = "database.example.com";
          database = "engelsystem";
          username = "engelsystem";
          password._secret = "/var/keys/engelsystem/database";
        };
        email = {
          driver = "smtp";
          host = "smtp.example.com";
          port = 587;
          from.address = "engelsystem@example.com";
          from.name = "example engelsystem";
          encryption = "tls";
          username = "engelsystem@example.com";
          password._secret = "/var/keys/engelsystem/mail";
        };
        autoarrive = true;
        min_password_length = 6;
        default_locale = "de_DE";
      };
```
