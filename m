From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Mon, 10 Aug 2020 11:34:00 +0000
Message-ID: <81432.rc467843758@nixpkgs.nixlore.dev>
In-Reply-To: <81432.rc467545663@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev> <81432.rc467545663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#discussion_r467843758
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -438,72 +510,64 @@ in
> [...]
> +
> +      serviceConfig = mkMerge [
> +        commonServiceConfig
> +        {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        }
> +      ];

Don't reproduced error with run `mysql_secure_installation`.
With mariadb `mysql_secure_installation`:
```
OTE: RUNNING ALL PARTS OF THIS SCRIPT IS RECOMMENDED FOR ALL MariaDB
      SERVERS IN PRODUCTION USE!  PLEASE READ EACH STEP CAREFULLY!

In order to log into MariaDB to secure it, we'll need the current
password for the root user. If you've just installed MariaDB, and
haven't set the root password yet, you should just press enter here.

Enter current password for root (enter for none):
ERROR 1698 (28000): Access denied for user 'root'@'localhost'
```
Working with `sudo mysql_secure_installation`.

With mysql working `mysql_secure_installation`:
```

Securing the MySQL server deployment.

Connecting to MySQL using a blank password.

VALIDATE PASSWORD PLUGIN can be used to test passwords
and improve security. It checks the strength of password
and allows the users to set only those passwords which are
secure enough. Would you like to setup VALIDATE PASSWORD plugin?

Press y|Y for Yes, any other key for No: y
```
