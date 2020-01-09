From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use systemd tmpfiles instead of preStart
Date: Thu, 09 Jan 2020 03:46:35 +0000
Message-ID: <75893.rc364548349@nixpkgs.nixlore.dev>
In-Reply-To: <75893.patch.15a9c80c056b@nixpkgs.nixlore.dev>
References: <75893@nixpkgs.nixlore.dev> <75893.patch.15a9c80c056b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75893#discussion_r364548349
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -159,22 +159,21 @@ in
> [...]
> 
> +    systemd.tmpfiles.rules = [
> +      "d /run/gdm/.config 0711 gdm gdm -"
> +    ] ++ optionals config.hardware.pulseaudio.enable [
> +      "L+ /run/gdm/.config/pulse - - - - ${pulseConfig}"
> +    ] ++ optionals config.services.gnome3.gnome-initial-setup.enable [
> +      # Create stamp file for gnome-initial-setup to prevent it starting in GDM.
> +      "f /run/gdm/.config/gnome-initial-setup-done 0711 gdm gdm yes"

This causes `nixos-rebuild switch` to fail:

```
setting up tmpfiles
[/etc/tmpfiles.d/nixos.conf:7] Invalid age 'yes'.
warning: error(s) occurred while switching to the new configuration
```

#77355
