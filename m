From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Wed, 10 May 2017 00:54:42 +0000
Message-ID: <25512.rc115635449@nixpkgs.nixlore.dev>
In-Reply-To: <25512.patch.eea751ba7d82@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.patch.eea751ba7d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r115635449
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -51,46 +51,55 @@ in
> [...]
> +      systemd.services.charybdis = {
> +        description = "Charybdis IRC daemon";
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          BANDB_DBPATH = "${cfg.statedir}/ban.db";
> +        };
> +        serviceConfig = {
> +          ExecStart   = "${charybdis}/bin/charybdis-ircd -foreground -logfile /dev/stdout -configfile ${configFile}";

I was thinking about adding service reload support on changes to the configuration file at some point which is similar to the problem you're trying to solve. For instance the prosody service is also doing this. This behavior makes a lot of sense for such services that are best used with long-running connections and service uptime.

I'm not sure though if charybdis supports config reloading by sending signals. One can at least manually reload the config via IRC commands as an oper.
