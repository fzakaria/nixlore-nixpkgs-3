From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:27:35 +0000
Message-ID: <18590.rc82694731@nixpkgs.nixlore.dev>
In-Reply-To: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82694731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/huginn.nix b/nixos/modules/services/misc/huginn.nix
> @@ -0,0 +1,728 @@
> [...]
> +      environment = filteredHuginnEnv;
> +      path = with pkgs; [
> +        config.services.postgresql.package
> +      ];
> +      preStart = ''
> +        rm -rf ${cfg.statePath}/tmp
> +        mkdir -p ${cfg.statePath}/log
> +        mkdir -p ${cfg.statePath}/tmp/pids

can be replaced by a single mkdir:

```
mkdir -p ${cfg.statePath}/log  ${cfg.statePath}/tmp/{pids,cache,sockets}
```
