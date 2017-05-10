From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Wed, 10 May 2017 20:52:04 +0000
Message-ID: <25512.rc115849600@nixpkgs.nixlore.dev>
In-Reply-To: <25512.rc115635449@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.rc115635449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r115849600
X-GitHub-Login: sh01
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

This doesn't really seem to be documented, but diving into the source shows that yes, charybdis supports this - to be precise, it will reload (only) ircd.conf on SIGHUP, (only) MOTD on SIGUSR1 and (only) ban files on SIGUSR2. Splitting it up like this seems kinda silly to me, but there it is.
I don't know how one would set up sending of those signals in the nix config for the service, though to do it for other files than MOTD would require also symlinking those to somewhere they can be changed (probably /etc/charybdis, next to the motd).
