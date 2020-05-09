From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 11:26:29 +0000
Message-ID: <87369.rc422485059@nixpkgs.nixlore.dev>
In-Reply-To: <87369.patch.05f74fb5d57b@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.patch.05f74fb5d57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422485059
X-GitHub-Login: aanderse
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

How do you tell the program what ports to use? As currently implemented this option doesn't add much value, the user can just set the `networking.firewall` option themselves.
