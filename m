From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Thu, 27 Jun 2019 17:50:22 +0000
Message-ID: <63863.rc298296398@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298296398
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,119 @@
> [...]
> +      description = "Yggdrasil Network Service";
> +      path = [ cfg.package ];
> +      bindsTo = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        mkdir -p /var/lib/yggdrasil/

there is `systemd.tmpfiles` which is now the preferred way to setup the working directory of services, you can see some implementations in this PR:
https://github.com/NixOS/nixpkgs/pull/56265/files
