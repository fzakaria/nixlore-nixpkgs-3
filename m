From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:15:42 +0000
Message-ID: <53416.rc327763291@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322038335@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322038335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327763291
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +      authentication = pkgs.lib.mkOverride 10 ''
> +        local all all trust
> +        host all all ::1/128 trust
> +      '';
> +      initialScript = pkgs.writeText "backend-initScript" ''
> +        CREATE ROLE funkwhale WITH LOGIN PASSWORD 'funkwhale' CREATEDB;
> +        CREATE DATABASE funkwhale WITH ENCODING 'utf8';
> +        GRANT ALL PRIVILEGES ON DATABASE funkwhale TO funkwhale;

fixed
