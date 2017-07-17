From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Date: Mon, 17 Jul 2017 11:28:19 +0000
Message-ID: <16327.c315729994@nixpkgs.nixlore.dev>
In-Reply-To: <16327@nixpkgs.nixlore.dev>
References: <16327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16327#issuecomment-315729994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be a good idea to set `NO_AT_BRIDGE=1` in [at-spi2-core.nix](https://github.com/NixOS/nixpkgs/blob/release-17.03/nixos/modules/services/desktops/gnome3/at-spi2-core.nix) when the service is not enabled? Something like this:

```nix
  config = mkMerge [
    mkIf config.services.gnome3.at-spi2-core.enable {
      environment.systemPackages = [ pkgs.at_spi2_core ];

      services.dbus.packages = [ pkgs.at_spi2_core ];
    }

    mkIf !config.services.gnome3.at-spi2-core.enable {
      environment.variables.NO_AT_BRIDGE = "1";
    }
  ]
```
