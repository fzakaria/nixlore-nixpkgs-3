From: "Jasper-Ben" <Jasper-Ben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Thu, 24 Oct 2024 12:18:20 +0000
Message-ID: <68489.c2435134486@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2435134486
X-GitHub-Login: Jasper-Ben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@99linesofcode, I am trying to consolidate the (for me) relevant information in this thread on using geoclue with beacondb. I think I have it correctly set up and the only reason why it is currently not working for me is that my area is currently not covered by the DB (I started uploading reports already) but I am not 100% sure. Also I am not sure whether I can still set a default timeZone with automatic-timezoned enabled. Maybe you (or someone else) could quickly confirm?

My config:

```nix
  # Set default timeZone to home time
  time.timeZone = lib.mkDefault "Europe/Berlin";
  # Enable automatic timezone updates 
  services.automatic-timezoned.enable = true;
  # Force enable required geoclue2 DemoAgent, since GNOME disables it: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1484030107
  services.geoclue2.enableDemoAgent = lib.mkForce true;
  # Use beacondb.net since Mozilla Location Service is retired: https://github.com/NixOS/nixpkgs/issues/321121
  services.geoclue2.geoProviderUrl = "https://beacondb.net/v1/geolocate";
```

The log output from geoclue:

```
sudo journalctl -u geoclue --follow
Okt 24 13:34:17 2693-nixos systemd[1]: Stopped Location Lookup Service.
Okt 24 13:34:17 2693-nixos systemd[1]: geoclue.service: Consumed 691ms CPU time, 38.5M memory peak, 0B memory swap peak, no IO, received 5.6K IP traffic, sent 5.3K IP traffic.
Okt 24 13:34:17 2693-nixos systemd[1]: Starting Location Lookup Service...
Okt 24 13:34:17 2693-nixos .geoclue-wrappe[16924]: Failed to open /etc/geoclue/conf.d/: Error opening directory “/etc/geoclue/conf.d/”: No such file or directory
Okt 24 13:34:17 2693-nixos systemd[1]: Started Location Lookup Service.
Okt 24 13:34:17 2693-nixos .geoclue-wrappe[16924]: Failed to query location: No WiFi networks found
Okt 24 13:34:21 2693-nixos .geoclue-wrappe[16924]: Failed to query location: Query location SOUP error: Not Found
Okt 24 13:40:23 2693-nixos .geoclue-wrappe[16924]: Service not used for 60 seconds. Shutting down..
Okt 24 13:40:23 2693-nixos systemd[1]: geoclue.service: Deactivated successfully.
Okt 24 13:40:23 2693-nixos systemd[1]: geoclue.service: Consumed 613ms CPU time, 38.5M memory peak, 0B memory swap peak, no IO, received 5.7K IP traffic, sent 5.5K IP traffic.
```
