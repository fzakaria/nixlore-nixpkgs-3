From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Optional services in Gnome 3
Date: Sat, 09 Jul 2016 20:09:57 +0000
Message-ID: <10241.c231553384@nixpkgs.nixlore.dev>
In-Reply-To: <10241@nixpkgs.nixlore.dev>
References: <10241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10241#issuecomment-231553384
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be an improvement over my current solution:

```
# Disable most of the services required by the optional Gnome packages.
# security.polkit.enable = mkForce false;
# services.udisks2.enable = mkForce false;
# services.accounts-daemon.enable = mkForce false;
services.geoclue2.enable = mkForce false;
# services.gnome3.at-spi2-core.enable = mkForce false;
services.gnome3.evolution-data-server.enable = mkForce false;
services.gnome3.gnome-documents.enable = mkForce false;
services.gnome3.gnome-keyring.enable = mkForce false;
services.gnome3.gnome-online-accounts.enable = mkForce false;
services.gnome3.gnome-user-share.enable = mkForce false;
# services.gnome3.gvfs.enable = mkForce false;
services.gnome3.seahorse.enable = mkForce false;
services.gnome3.sushi.enable = mkForce false;
services.gnome3.tracker.enable = mkForce false;
# hardware.pulseaudio.enable = mkForce false;
services.telepathy.enable = mkForce false;
# networking.networkmanager.enable = mkForce false;
# services.upower.enable = mkForce false;
hardware.bluetooth.enable = mkForce false;
```
