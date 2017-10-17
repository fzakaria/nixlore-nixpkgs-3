From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Import DBUS session bus address & Xauthority
Date: Tue, 17 Oct 2017 02:10:42 +0000
Message-ID: <30467.rc145013157@nixpkgs.nixlore.dev>
In-Reply-To: <30467.rc145009449@nixpkgs.nixlore.dev>
References: <30467@nixpkgs.nixlore.dev> <30467.rc145009449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30467#discussion_r145013157
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -95,6 +95,10 @@ let
>        # Tell systemd about our $DISPLAY. This is needed by the
>        # ssh-agent unit.
>        ${config.systemd.package}/bin/systemctl --user import-environment DISPLAY
> +      ${config.systemd.package}/bin/systemctl --user import-environment XAUTHORITY
> +
> +      # Tell systemd about the dbus session bus address. This is required by user units using the session bus.
> +      ${config.systemd.package}/bin/systemctl --user import-environment DBUS_SESSION_BUS_ADDRESS

I think it's more clear to have it on multiple lines but I'm OK with changing it to one.
