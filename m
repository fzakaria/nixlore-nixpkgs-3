From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Sat, 16 May 2020 13:51:48 +0000
Message-ID: <87867.rc426155442@nixpkgs.nixlore.dev>
In-Reply-To: <87867.rc426128284@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev> <87867.rc426128284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#discussion_r426155442
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -133,16 +133,6 @@ in {
> [...]
> -    systemd.tmpfiles.rules = [
> -      "d /var/cache/netdata 0755 ${cfg.user} ${cfg.group} -"
> -      "Z /var/cache/netdata - ${cfg.user} ${cfg.group} -"
> -      "d /var/log/netdata 0755 ${cfg.user} ${cfg.group} -"
> -      "Z /var/log/netdata - ${cfg.user} ${cfg.group} -"
> -      "d /var/lib/netdata 0755 ${cfg.user} ${cfg.group} -"
> -      "Z /var/lib/netdata - ${cfg.user} ${cfg.group} -"
> -      "d /etc/netdata 0755 ${cfg.user} ${cfg.group} -"

Replaced to
```
        # Configuration directory and mode
        ConfigurationDirectory = "netdata";
        ConfigurationDirectoryMode = "0755";
```
