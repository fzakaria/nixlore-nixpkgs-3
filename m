From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sun, 15 Dec 2019 01:41:27 +0000
Message-ID: <73959.rc357948045@nixpkgs.nixlore.dev>
In-Reply-To: <73959.rc355123484@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.rc355123484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r357948045
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -42,75 +129,129 @@ in
> [...]
> +      ''
> +        < '${package.out}/wwwroot/cgi-bin/awstats.model.conf' > "$out"
> +      '');
> +    }) cfg.configs;
> +
> +    # create data directory with the correct permissions
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' - ${config.services.nginx.user} ${config.services.nginx.group} - -"

`awstats` needs write access to this folder. I've changed the owner to root, and once we're able to make `awstats` run as its own user, the owner of the folder should be changed to the `awstats` user.
