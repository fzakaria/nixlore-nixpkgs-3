From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome-gnome-shell doesn't work in 17.09
Date: Tue, 23 Jan 2018 23:33:23 +0000
Message-ID: <34184.c359968448@nixpkgs.nixlore.dev>
In-Reply-To: <34184@nixpkgs.nixlore.dev>
References: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184#issuecomment-359968448
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can definitely run services from different paths. For example, if you register `unstable` channel to your path, you can use the following configuration.nix.
```nix
{
  imports = [
    <unstable/nixos/modules/services/desktops/gnome3/chrome-gnome-shell.nix>
  ];

  # Disable the module from the default channel
  disabledModules = [ "desktops/gnome3/chrome-gnome-shell.nix" ];

  services.gnome3.chrome-gnome-shell.enable = true;

  nixpkgs.config.firefox.enableGnomeExtensions = true;

  nixpkgs.config.packageOverrides = super: {
    firefox = unstable.firefox;

    # Not sure if this is necessary, or the module picks up the package from the channel
    chrome-gnome-shell = unstable.chrome-gnome-shell;
  };
}
```
