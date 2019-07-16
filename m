From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Tue, 16 Jul 2019 21:35:12 +0000
Message-ID: <64552.rc304130655@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.e9b167bef4a7@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.e9b167bef4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r304130655
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +    services.udev.packages = [ cfg.driverPackage ];
> +    services.dbus.packages = [ dbusServiceFile ];
> +
> +    # A user must be a member of the plugdev group in order to start
> +    # the openrazer-daemon. Therefore we make sure that the plugdev
> +    # group exists.
> +    users.groups = { plugdev = {}; };

Can also just do `users.groups.plugdev = {};` here
