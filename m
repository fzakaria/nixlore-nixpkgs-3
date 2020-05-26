From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Tue, 26 May 2020 15:05:31 +0000
Message-ID: <87867.rc430483940@nixpkgs.nixlore.dev>
In-Reply-To: <87867.patch.2f6a18af5a76@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev> <87867.patch.2f6a18af5a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#discussion_r430483940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -158,11 +148,31 @@ in {
> [...]
>          User = cfg.user;
>          Group = cfg.group;
> -        # Runtime directory and mode
> -        RuntimeDirectory = "netdata";
> -        RuntimeDirectoryMode = "0755";
>          # Performance
>          LimitNOFILE = "30000";
> +        # Runtime directory and mode

I would say none of these options depend on a particular systemd version. Systemd will just ignore unknown options. The only side-effect is that if options like `RuntimeDirectory` are not available the same directories have to be created through other means i.e. packaging scripts/package manager.
