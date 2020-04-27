From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apropos: init
Date: Mon, 27 Apr 2020 07:43:37 +0000
Message-ID: <76841.rc415584532@nixpkgs.nixlore.dev>
In-Reply-To: <76841.rc362649017@nixpkgs.nixlore.dev>
References: <76841@nixpkgs.nixlore.dev> <76841.rc362649017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76841#discussion_r415584532
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/apropos.nix b/nixos/modules/misc/apropos.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.tmpfiles.rules = [ "d /var/cache/man 0755 root root -" ];
> +
> +    system.activationScripts.apropos = ''
> +      ${pkgs.mandb}/bin/mandb

@rnhmjoj can you please have a look? It would be great to fix this old issue. Thank you.
