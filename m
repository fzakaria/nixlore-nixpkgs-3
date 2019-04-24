From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client asks to connect accounts after each reboot
Date: Wed, 24 Apr 2019 00:56:54 +0000
Message-ID: <60012.c486026665@nixpkgs.nixlore.dev>
In-Reply-To: <60012@nixpkgs.nixlore.dev>
References: <60012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60012#issuecomment-486026665
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 

> Anything interesting shown on the console on `nextcloud-client` startup?

```
$ nextcloud
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
[20892:20956:0424/024244.635185:ERROR:nss_util.cc(748)] After loading Root Certs, loaded==false: NSS error code: -8018
```

```
$ .nextcloud-wrapped --logwindow

[OCC::WebFlowCredentials::fetchFromKeychain 	Fetch from keyhchain!
[OCC::AccountState::slotCredentialsFetched 	Fetched credentials for "https://***" attempting to connect
[OCC::WebFlowCredentials::createQNAM 	Get QNAM
// ...
[OCC::AccountState::slotConnectionValidatorResult 	AccountState connection status change:  
OCC::ConnectionValidator::Undefined -> OCC::ConnectionValidator::CredentialsNotReady
[OCC::AccountState::slotInvalidCredentials 	Invalid credentials for "https://***" asking user
[OCC::AccountState::setState 	AccountState state change:  "Disconnected" -> "Asking Credentials"
[OCC::FolderMan::slotAccountStateChanged 	Account "***@***" disconnected or paused, terminating or descheduling sync folders
```

> How does your desktop environment look like?

Here are some extracts from my `configuration.nix` that look like they could be relevant:

```nix
{ config, pkgs, ... }:

{
# ...
hardware.opengl.driSupport32Bit = true;
# ...
nix.useSandbox = true;
# ...
environment.systemPackages = with pkgs; [
  # ...
  gnome3.gnome_keyring
  gnome3.gnome-packagekit
  gnome3.gnome_session
  gnome3.gnome-disk-utility
  gnome3.gnome-tweak-tool
  gnome3.mutter
  # ...
  libgnome_keyring
  # ...
];
# ...
services.gnome3 = {
  gnome-keyring.enable = true;
  tracker.enable = false;
  tracker-miners.enable = false;
};
# ...
  services.xserver = {
    enable = true;

    config = ''
      Section "InputClass"
      Identifier "Ignore Touchscreen"
      MatchIsTouchscreen "on"
      Option "Ignore" "on"
      EndSection
    '';


    layout = "de";

    desktopManager.gnome3 = {
      enable = true;
      extraGSettingsOverrides = ''
[org.gnome.desktop.background]
show-desktop-icons=true
[org.gnome.desktop.calendar]
show-weekdate=true
[org.gnome.desktop.input-sources]
sources=[('xkb','de')]
[org.gnome.desktop.interface]
clock-show-date=true
clock-show-seconds=true
scaling-factor=2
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

# ...

}
```
