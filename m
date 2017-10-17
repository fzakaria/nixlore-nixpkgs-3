From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Import DBUS session bus address & Xauthority
Date: Tue, 17 Oct 2017 01:30:59 +0000
Message-ID: <30467.rc145009449@nixpkgs.nixlore.dev>
In-Reply-To: <30467.patch.40f402cf653d@nixpkgs.nixlore.dev>
References: <30467@nixpkgs.nixlore.dev> <30467.patch.40f402cf653d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30467#discussion_r145009449
X-GitHub-Login: Mic92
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

The following should be possible according to man page:

```nix
${config.systemd.package}/bin/systemctl --user import-environment DISPLAY XAUTHORITY DBUS_SESSION_BUS_ADDRESS
```
