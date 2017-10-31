From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Tue, 31 Oct 2017 06:58:53 +0000
Message-ID: <30518.rc147907388@nixpkgs.nixlore.dev>
In-Reply-To: <30518.rc145294917@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.rc145294917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r147907388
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

I'd argue that it's in our interest to make NixOS as safe as possible (within reason obviously) even if that means patching upstream to act more sane. Especially since the patching is just 2 sed invocations.
