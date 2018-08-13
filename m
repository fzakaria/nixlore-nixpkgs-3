From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.4 -> 0.7
Date: Mon, 13 Aug 2018 10:20:59 +0000
Message-ID: <44890.rc209558689@nixpkgs.nixlore.dev>
In-Reply-To: <44890.patch.d73fd699529a@nixpkgs.nixlore.dev>
References: <44890@nixpkgs.nixlore.dev> <44890.patch.d73fd699529a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44890#discussion_r209558689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -26,7 +26,21 @@ in {
> [...]
> +      serviceConfig = {
> +        Type = "dbus";
> +        BusName = "net.connman.iwd";
> +        ExecStart = "${pkgs.iwd}/libexec/iwd";
> +      };
> +    };
> +
> +    systemd.services."net-connman-iwd" = {

The dbus service file should be rather read from the package and iwd added to `services.dbus.packages`: 
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/fwupd.nix#L83

Dbus services are a separate from systemd services and read by the dbus daemon from /etc/dbus-1/session.conf on startup.
