From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lidarr: Add dataDir option
Date: Mon, 21 Oct 2019 20:58:33 +0000
Message-ID: <71461.rc337236459@nixpkgs.nixlore.dev>
In-Reply-To: <71461.patch.9319dd17d803@nixpkgs.nixlore.dev>
References: <71461@nixpkgs.nixlore.dev> <71461.patch.9319dd17d803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71461#discussion_r337236459
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lidarr.nix b/nixos/modules/services/misc/lidarr.nix
> @@ -44,6 +50,10 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"

Note that if the default value of `dataDir` is used then `/var/lib/lidarr/.config` and `/var/lib/lidarr` will be owned by `root`. Is this a problem?
