From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Fri, 05 Jun 2020 20:53:24 +0000
Message-ID: <79559.rc436159267@nixpkgs.nixlore.dev>
In-Reply-To: <79559.patch.30b127110d59@nixpkgs.nixlore.dev>
References: <79559@nixpkgs.nixlore.dev> <79559.patch.30b127110d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559#discussion_r436159267
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -126,11 +188,12 @@ in
>          ''}
>          touch ${stateDir}/dev/random
>          ${pkgs.utillinux}/bin/mount --bind -n /dev/urandom ${stateDir}/dev/random
> +        ${optionalString cfg.enableRemoteAccess "${pkgs.unbound}/bin/unbound-control-setup -d ${stateDir}"}

Shouldn't this be `cfg.package`?
