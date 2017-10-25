From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Wed, 25 Oct 2017 11:23:26 +0000
Message-ID: <30518.rc146826296@nixpkgs.nixlore.dev>
In-Reply-To: <30518.rc145294917@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.rc145294917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r146826296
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

Is it really worth adding a patch (and I'd think this shouldn't be applied to the package itself) just so the service can run as non-root for startup though? It already switches to the given user after startup with the -U option.
