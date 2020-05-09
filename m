From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 11:56:08 +0000
Message-ID: <87369.rc422487144@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485176@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422487144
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

I will look into this. I was having issues getting it to work and ended up here, but this was probably not causing my original issue.
