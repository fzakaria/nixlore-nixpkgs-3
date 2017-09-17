From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollum service: init
Date: Sun, 17 Sep 2017 10:27:44 +0000
Message-ID: <29476.rc139307081@nixpkgs.nixlore.dev>
In-Reply-To: <29476.rc139306181@nixpkgs.nixlore.dev>
References: <29476@nixpkgs.nixlore.dev> <29476.rc139306181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29476#discussion_r139307081
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -0,0 +1,96 @@
> [...]
> +      path = [ pkgs.git ];
> +
> +      preStart = ''
> +        # All of this is safe to be run on an existing repo
> +        mkdir -p ${cfg.stateDir}
> +        git init ${cfg.stateDir}
> +        chmod 755 ${cfg.stateDir}
> +        chown -R gollum:gollum ${cfg.stateDir}

Thanks! This part was meant as a temporarily solution I forgot to fix. I'd like to let users the choice of renaming the `gollum` user. This means, that line 78 is supposed to look like this:

```
chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
```

If you think, that with this solution I would'nt need a static UID/GID, I will remove them.
