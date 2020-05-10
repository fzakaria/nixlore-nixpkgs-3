From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 10 May 2020 13:31:09 +0000
Message-ID: <87369.rc422646076@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422485059@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422646076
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

If this is just a taste thing I would prefer to leave this in, as it makes sense to me that the ability to open the ports required for a service can be configured together with the service. Alternatively I would just open the ports to make sure it works out of the box anyway, but then you lose the flexibility to change the ports in the web interface and still have everything work. Also, for my situation I only use the WiFi option, so I can keep the other ports closed in my configuration.nix .

If this is a requirement for getting it accepted I will take it out of course.
