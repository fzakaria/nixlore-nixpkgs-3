From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 12:01:28 +0000
Message-ID: <87369.rc422487533@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc422486221@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc422486221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r422487533
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urserver.nix b/nixos/modules/services/x11/urserver.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    environment.systemPackages = [ pkgs.urserver ];
> +
> +    systemd.services.urserver = {
> +      description = ''
> +        Server for Unified Remote: The one-and-only remote for your computer.
> +      '';
> +      wantedBy = [ "graphical.target" ];

See above.

Thanks for the quick reviews - I will have to pick it up again tomorrow.
