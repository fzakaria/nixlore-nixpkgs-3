From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locatedb: fix startup fail due to systemd path capabilities
Date: Wed, 11 Oct 2017 11:18:08 +0000
Message-ID: <30312.rc143979980@nixpkgs.nixlore.dev>
In-Reply-To: <30312.patch.70c3f56bdd37@nixpkgs.nixlore.dev>
References: <30312@nixpkgs.nixlore.dev> <30312.patch.70c3f56bdd37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30312#discussion_r143979980
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -147,8 +157,9 @@ in {
>          serviceConfig.PrivateTmp = "yes";
>          serviceConfig.PrivateNetwork = "yes";
>          serviceConfig.NoNewPrivileges = "yes";
> -        serviceConfig.ReadOnlyDirectories = "/";
> -        serviceConfig.ReadWriteDirectories = dirOf cfg.output;
> +        serviceConfig.ReadOnlyPaths = "/";
> +        # TODO: one could try to further reduce this to cfg.output by pre-creating the file in locatedb-setup
> +        serviceConfig.ReadWritePaths = dirOf cfg.output;

`ConditionPathExists=` might also lead to better error messages.
