From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client asks to connect accounts after each reboot
Date: Fri, 26 Apr 2019 20:09:36 +0000
Message-ID: <60012.c487185671@nixpkgs.nixlore.dev>
In-Reply-To: <60012@nixpkgs.nixlore.dev>
References: <60012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60012#issuecomment-487185671
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked this with the following VM:

``` nix
{
  gnome3vm = { pkgs, ... }: {
    virtualisation.memorySize = 8192;
    users.extraUsers.vm = {
      password = "vm";
      isNormalUser = true;
    };
    environment.systemPackages = with pkgs; [
      gnome3.gnome_keyring
      gnome3.gnome-packagekit
      gnome3.gnome_session
      gnome3.gnome-disk-utility
      gnome3.gnome-tweak-tool
      gnome3.mutter
      libgnome_keyring
      nextcloud-client
    ];
    services.gnome3 = {
      gnome-keyring.enable = true;
      tracker.enable = false;
      tracker-miners.enable = false;
    };
    services.xserver = {
      enable = true;
      desktopManager.gnome3 = {
        enable = true;
        extraGSettingsOverrides = ''
          [org.gnome.desktop.background]
          show-desktop-icons=true
          [org.gnome.desktop.calendar]
          show-weekdate=true
          [org.gnome.desktop.interface]
          clock-show-date=true
          clock-show-seconds=true
          show-battery-percentage=true
          [org.gnome.desktop.privacy]
          hide-identity=true
          report-technical-problems=true
          [org.gnome.desktop.sound]
          event-sounds=false
          [org.gnome.mutter]
          experimental-features=['scale-monitor-framebuffer']
          [org.gnome.nautilus.icon-view]
          defualt-zoom-level=small
          [org.gnome.nautilus.list-view]
          use-tree-view=true
          [org.gnome.nautilus.preferences]
          always-use-location-entry=true
          automatic-decompressoin=false
          default-folder-viewer='list-view'
          executable-text-activation='ask'
          show-hidden-files=true
        '';
      };

      displayManager.gdm = {
        enable = true;
      };
    };
  };
}
```

It's based on the GNOME3 config from @caugner and can be built by running `NIX_PATH=nixpkgs/path/to/nixpkgs nixos-build-vms vmtest.nix`.
