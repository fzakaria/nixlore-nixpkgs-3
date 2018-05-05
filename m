From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLS support is not available in Evolution's calendar view
Date: Sat, 05 May 2018 11:52:20 +0000
Message-ID: <39910.c386800186@nixpkgs.nixlore.dev>
In-Reply-To: <39910@nixpkgs.nixlore.dev>
References: <39910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39910#issuecomment-386800186
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, quite a few packages depend on eds so rebuild of GNOME is to be expected. But since it is a systemd service, you might try to merge the following to your configuration:

```nix
let
  eds = pkgs.gnome3.evolution-data-server.overrideAttrs (super: {
    nativeBuildInputs = super.nativeBuildInputs ++ [ pkgs.wrapGAppsHook ];
    buildInputs = super.buildInputs ++ [ pkgs.glib-networking ];
    preFixup = "";
  });
in {
  services.gnome3.evolution-data-server.enable = false;

  environment.systemPackages = [ eds ];

  services.dbus.packages = [ eds ];

  systemd.packages = [ eds ];
}
```

You may need to reload the daemon definitions in systemd or restart your session or something to make the change express itself.
