From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 11:55:02 +0000
Message-ID: <87369.rc422487038@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485059@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422487038
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable Unified Remote server.
> +      '';
> +    };
> +
> +    usedTCPPorts = mkOption {

The server also spins up a webserver, the port configuration can be tweaked there.
It does mean that is something that the user has to tweak to taste anyway, so maybe the related nixos service options are indeed redundant. It does at least serve as a reminder that some ports need to be opened (something I ran into myself).
