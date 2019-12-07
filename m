From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sat, 07 Dec 2019 14:03:03 +0000
Message-ID: <73959.rc355123484@nixpkgs.nixlore.dev>
In-Reply-To: <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r355123484
X-GitHub-Login: aanderse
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

```suggestion
      "d '${cfg.dataDir}'"
```

Given the service runs as `root` is there a specific reason this needs to be owned by `nginx`?
