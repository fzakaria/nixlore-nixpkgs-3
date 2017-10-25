From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Wed, 25 Oct 2017 10:40:35 +0000
Message-ID: <30518.rc146818217@nixpkgs.nixlore.dev>
In-Reply-To: <30518.rc145294917@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.rc145294917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r146818217
X-GitHub-Login: peterhoeg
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

We could actually make it work. 3 things are needed:

1) Add RuntimeDirectory = "usbmuxd" to the service definition

2) Patch src/main.c to change the path to the pid from ```/var/run/usbmuxd.pid``` to ```/run/usbmuxd/usbmuxd.pid```.

3) Patch src/main.c to change the path to the socket.
