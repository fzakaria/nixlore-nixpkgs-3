From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager needs dconf as runtime dependencie to store settings
Date: Tue, 25 Dec 2018 16:02:24 +0000
Message-ID: <52777.c449860200@nixpkgs.nixlore.dev>
In-Reply-To: <52777@nixpkgs.nixlore.dev>
References: <52777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449860200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dconf-service` executable is not on `PATH`, though. It is launched by the D-Bus daemon.

You can see it clearly in the following system configuration:

```nix
  environment.systemPackages = with pkgs; [
    (gnome3.dconf.overrideAttrs (super: {
      postInstall = ''
        rm -r $out/share/dbus-1
      '';
    }))
  ];
```

The service will not start with this snippet. On the other hand, if you remove the `postInstall` section, it will start correctly. I am not really sure why the service is even registered in this case; the proper way to register a D-Bus service is though `services.dbus.packages` option.

Nix currently simply does not have any mechanism that would allow modifying the global system state when a package is installed. Actually, that would be a huge violation of purity.

As a side note, there is `propagatedUserEnvPkgs` hack that adds the listed dependencies to the profile the package is installed to, but that would only work when the package was added to the system profile (through `environment.systemPackages`), relying on the accidental service registration described above. In all other cases, the global service would still need to be registered manually.
