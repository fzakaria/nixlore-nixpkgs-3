From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Wed, 01 Feb 2017 06:47:14 +0000
Message-ID: <21593.rc98836045@nixpkgs.nixlore.dev>
In-Reply-To: <21593.rc94353365@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.rc94353365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r98836045
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/networkd-notify.nix b/nixos/modules/services/desktops/networkd-notify.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  config = mkIf config.services.networkd-notify.enable {
> +
> +    environment.systemPackages = [ pkgs.networkd-notify ];
> +
> +    systemd.services.networkd-notify = {
> +      description = "networkd desktop notification";
> +      wantedBy    = [ "multi-user.target" ];

You need to run it as a user service:

```systemd.user.services.networkd-notify``` vs ```systemd.services.networkd-notify```

That also means ```multi-user.target``` is not available. With systemd 232 soon entering master, that should instead be ```graphical-session.target```.
