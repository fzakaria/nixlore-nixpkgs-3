From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Bluetooth
Date: Mon, 23 Jan 2017 04:24:37 +0000
Message-ID: <13289.c274397979@nixpkgs.nixlore.dev>
In-Reply-To: <13289@nixpkgs.nixlore.dev>
References: <13289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13289#issuecomment-274397979
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this should be moved into another issue, but it seems most relevant here, given that the information in the wiki/internet seems to not be working enough to set things up right.

I have done all the steps in the wiki and @MasseGuillaume's gist, and it fails for me on the connecting part, with `Failed to connect: org.bluez.Error.Failed`. 
(Aside: I do not see the point in specifying bluez as pkgs.bluez5 now it appears to be the default in unstable, but nonetheless have it.)

I'm getting a lot of:
```log
bluetoothd[1876]: a2dp-sink profile connect failed for 00:E0:4C:A1:0D:94: Protocol not available
```
in the results of `systemctl status -l dbus-org.bluez`. Google would suggest that's because pulseaudio doesn't have bluetooth support, but I am using the pulseaudioFull package, and pactl list clearly shows the following modules:

- module-bluetooth-policy
- module-bluetooth-discover
- module-bluez5-discover
- module-bluez4-discover

Restarting pulseaudio also appears to have no effect.

The relevant parts of my configuration are:
  ```nix
hardware = {
    pulseaudio = {
      enable = true;
      systemWide = true;
      support32Bit = true;
      package = pkgs.pulseaudioFull;
    };
    bluetooth.enable = true;
  };
```
And in my custom packages:
```nix
  bluez = pkgs.bluez5;
```
I also put bluez in and out of the package list for no affect.

Anyway, thanks for reading. Thought it might be worth pointing out that the current docs are not enough to get BT audio working for me...
