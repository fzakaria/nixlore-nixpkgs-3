From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Tue, 25 Feb 2020 04:42:13 +0000
Message-ID: <80561.rc383655630@nixpkgs.nixlore.dev>
In-Reply-To: <80561.rc383606043@nixpkgs.nixlore.dev>
References: <80561@nixpkgs.nixlore.dev> <80561.rc383606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80561#discussion_r383655630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -0,0 +1,82 @@
> [...]
> +    security.pam.services.cage.text = ''
> +      auth    required pam_unix.so nullok
> +      account required pam_unix.so
> +      session required pam_unix.so
> +      session required ${pkgs.systemd}/lib/security/pam_systemd.so
> +    '';
> +
> +    systemd.targets.graphical.wants = [ "cage@tty1.service" ];

I also didn't manually add it either - I thought something got confused by the template unit, but if you didn't see it, we can ignore it for now, and I'll do some more debugging later.
