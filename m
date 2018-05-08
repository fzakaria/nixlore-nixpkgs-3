From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] telnetd: init module
Date: Tue, 08 May 2018 10:48:50 +0000
Message-ID: <40160.rc186687039@nixpkgs.nixlore.dev>
In-Reply-To: <40160.rc186605923@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev> <40160.rc186605923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160#discussion_r186687039
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  config = mkIf config.services.telnet.enable {
> +
> +    networking.firewall.allowedUDPPorts =  [ cfg.port ];
> +
> +    users.extraUsers.telnetd.uid = config.ids.uids.telnetd;
> +    users.extraGroups.telnetd.gid = config.ids.gids.telnetd;

Yes, but does telnet create any files of its own?
