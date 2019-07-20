From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: do not use nogroup
Date: Sat, 20 Jul 2019 11:17:45 +0000
Message-ID: <65078.rc305576624@nixpkgs.nixlore.dev>
In-Reply-To: <65078.patch.8317663b9427@nixpkgs.nixlore.dev>
References: <65078@nixpkgs.nixlore.dev> <65078.patch.8317663b9427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65078#discussion_r305576624
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -403,18 +403,12 @@ in {
> [...]
> -                chmod 400 ${cfg.configDir}/cert.pem
> +                install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.declarative.cert} ${cfg.configDir}/cert.pem
>                ''}
>                ${optionalString (cfg.declarative.key != null) ''
> -                cp ${toString cfg.declarative.key} ${cfg.configDir}/key.pem
> -                chown ${cfg.user}:${cfg.group} ${cfg.configDir}/key.pem
> -                chmod 400 ${cfg.configDir}/key.pem
> +                install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.declarative.key} ${cfg.configDir}/key.pem

@peterhoeg I **want** to say we should replace the entire `ExecStartPre` bit with `systemd.tmpfiles.rules` ... **but** as we [recently found out](https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303837920) that would cause problems for users who set the `configDir` to somewhere within their own home directory, which I'm told *maybe* we shouldn't be supporting...

I'm wondering what @andir, @flokli, and @grahamc have to say about this case.
