From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 10 May 2020 13:25:44 +0000
Message-ID: <87369.rc422645460@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485176@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422645460
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +      description = ''
> +        Server for Unified Remote: The one-and-only remote for your computer.
> +      '';
> +      wantedBy = [ "graphical.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        ExecStart = ''

It seems the forking type is necessary, if I run it without it, the process dies.
If you run it from the command line it allows for command line input, so it's surely intended to run forked with --daemon I would say.
