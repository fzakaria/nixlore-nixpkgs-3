From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Thu, 25 May 2017 21:27:28 +0000
Message-ID: <25512.rc118589261@nixpkgs.nixlore.dev>
In-Reply-To: <25512.rc115635449@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.rc115635449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r118589261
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

Oh, thanks for looking into this. Anyway, I'll try that if I get around eventually. This pulll request looks good for now so let's merge this. :)
