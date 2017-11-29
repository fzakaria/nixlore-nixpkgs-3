From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Wed, 29 Nov 2017 06:59:36 +0000
Message-ID: <32045.rc153705619@nixpkgs.nixlore.dev>
In-Reply-To: <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r153705619
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,86 @@
> [...]
> +      chown -R lirc:lirc /var/run/lirc
> +    '';
> +
> +    systemd.sockets.lircd = {
> +      description = "LIRC";
> +      wantedBy = [ "sockets.target" ];
> +      socketConfig = {
> +        ListenStream = "/var/run/lirc/lircd";

Use `/run/lirc/lircd`.
