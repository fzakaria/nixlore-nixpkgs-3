From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] NetworkManager, ModemManager: move all symlinks to alias, add alias for modem-manager.service
Date: Fri, 04 Oct 2019 00:35:38 +0000
Message-ID: <70325.rc331305526@nixpkgs.nixlore.dev>
In-Reply-To: <70325.rc331300784@nixpkgs.nixlore.dev>
References: <70325@nixpkgs.nixlore.dev> <70325.rc331300784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70325#discussion_r331305526
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -470,14 +470,25 @@ in {
> [...]
>        '';
>  
> -      aliases = [ "dbus-org.freedesktop.NetworkManager.service" ];
> +      aliases = [
> +        "dbus-org.freedesktop.NetworkManager.service"
> +        # Add the legacy service name from before #51382 to prevent NetworkManager
> +        # from not starting back up:
> +        # TODO: remove this once 19.09 is released

> Not entirely sure. But it's there to handle rebuild switch from legacy-name to new config with upstream name. So unstable users should have the upstream name already?

Now that I think about it, making guarantees like this for unstable doesn't seem right.
We just want to make sure that rebuild switching from  `19.03 -> 19.09` works fine.
I'm not sure if `18.09 -> 19.03` would be a seamless switch.
