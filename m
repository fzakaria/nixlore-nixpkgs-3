From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Tue, 03 Jan 2017 01:08:02 +0000
Message-ID: <21593.rc94353365@nixpkgs.nixlore.dev>
In-Reply-To: <21593.patch.1dabb158f6d2@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.patch.1dabb158f6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r94353365
X-GitHub-Login: Mic92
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

Does a system service running as root find a user dbus session? (I have not tried it out yet - but it surprises me).
How is the service supposed to work? There is no `ExecStart` here. I think you probably want a user service here.
