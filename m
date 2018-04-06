From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Fri, 06 Apr 2018 22:59:08 +0000
Message-ID: <38533.rc179893970@nixpkgs.nixlore.dev>
In-Reply-To: <38533.patch.b3aa9ecdf896@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.patch.b3aa9ecdf896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179893970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
> @@ -0,0 +1,48 @@
> [...]
> +          mkdir -p /var/lib/duplicati/
> +        }
> +        chown -R duplicati:duplicati /var/lib/duplicati/
> +        chmod 0700 /var/lib/duplicati/
> +      '';
> +
> +      serviceConfig = {
> +        Type = "simple";

This is the default, you can omit this
