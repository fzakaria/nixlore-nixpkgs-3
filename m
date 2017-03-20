From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add extraConfig option
Date: Mon, 20 Mar 2017 13:23:44 +0000
Message-ID: <23427.rc106898752@nixpkgs.nixlore.dev>
In-Reply-To: <23427.patch.30a282a41663@nixpkgs.nixlore.dev>
References: <23427@nixpkgs.nixlore.dev> <23427.patch.30a282a41663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23427#discussion_r106898752
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -30,6 +44,11 @@ in
>  
>      environment.systemPackages = [ bluez-bluetooth pkgs.openobex pkgs.obexftp ];
>  
> +    environment.etc = singleton {
> +      source = pkgs.writeText "main.conf" cfg.extraConfig;
> +      target = "bluetooth/main.conf";
> +    };

In general, we don't like polluting the `/etc` namespace with files that aren't needed. In this case it seems the config cannot be overridden for bluetoothd according to its manpage, so we'll have to do it like that.
