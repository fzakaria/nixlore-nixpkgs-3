From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Sat, 26 Jan 2019 05:30:17 +0000
Message-ID: <54495.rc251188974@nixpkgs.nixlore.dev>
In-Reply-To: <54495.rc250783347@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.rc250783347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251188974
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -90,52 +90,49 @@ in {
> [...]
> +      unitConfig.Documentation = "man:sshguard(8)";
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = let
> +          list_whitelist = ( name:  "-w ${name} ");
> +        in ''
> +          ${pkgs.sshguard}/bin/sshguard -a ${toString cfg.attack_threshold} ${optionalString (cfg.blacklist_threshold != null) "-b ${toString cfg.blacklist_threshold}:${cfg.blacklist_file} "}-p ${toString cfg.blocktime} -s ${toString cfg.detection_time} ${toString (map list_whitelist cfg.whitelist)}

Indeed. I cleaned it up now that I was at it.
