From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea module: init at 1.1.3
Date: Fri, 01 Sep 2017 15:16:32 +0000
Message-ID: <28851.rc136598912@nixpkgs.nixlore.dev>
In-Reply-To: <28851.patch.d11b7042f6c9@nixpkgs.nixlore.dev>
References: <28851@nixpkgs.nixlore.dev> <28851.patch.d11b7042f6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28851#discussion_r136598912
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -0,0 +1,405 @@
> [...]
> +
> +    system.activationScripts.gitea = ''
> +      mkdir -p ${cfg.stateDir}
> +      chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
> +    '';
> +
> +    systemd.services.gitea = {
> +      description = "Gitea (Go Git Service)";

`"Gitea"` is enough here. Reason: on boot it will show the `description` as name: 

Something like:
```
Starting Gitea...
```
