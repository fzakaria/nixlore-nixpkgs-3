From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Wed, 18 Oct 2017 06:44:28 +0000
Message-ID: <30518.rc145327722@nixpkgs.nixlore.dev>
In-Reply-To: <30518.rc145294917@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.rc145294917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r145327722
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
> @@ -0,0 +1,25 @@
> [...]
> +      needed for transferring data from and to iOS devices (see ifuse). Also
> +      this may enable plug-n-play tethering for iPhones.
> +    '';
> +  };
> +
> +  config = mkIf config.services.usbmuxd.enable {
> +    systemd.services.usbmuxd = {
> +      description = "usbmuxd";

I have tested this module, using it on my system (with unstable).

I tried to make it work with non-root, that is by having it being started by non-root, which gave me the problem that it wants to create `/var/run/usbmuxd.pid` (even when run in foreground), which isn't possible as non-root afaik. It complains if the file exists already and the location is hardcoded, would require patching to change it.

Now what I haven't tried is using its `-U <user>` which changes to the given user after startup, but since it still has root permissions at start anyways and the additional effort to create a user I decided it's not worth it. On second thought, `-U` would be a good idea, since the real danger of it isn't in usbmuxd itself, but in the devices you connect, which only happens after startup. I'll have a look at it again later today.

Note: User needs to be in `disk` group.
