From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Fri, 06 Apr 2018 23:01:41 +0000
Message-ID: <38533.rc179894275@nixpkgs.nixlore.dev>
In-Reply-To: <38533.patch.b3aa9ecdf896@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.patch.b3aa9ecdf896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179894275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
> @@ -0,0 +1,48 @@
> [...]
> +      preStart = ''
> +        test -d /var/lib/duplicati/ || {
> +          echo "Creating duplicati data directory in /var/lib/duplicati/"
> +          mkdir -p /var/lib/duplicati/
> +        }
> +        chown -R duplicati:duplicati /var/lib/duplicati/
> +        chmod 0700 /var/lib/duplicati/
> +      '';

You can add `createHome = true` to the user declaration, then all of this is done automatically for you and you can omit `preStart` and `PermissionsStartOnly`.
