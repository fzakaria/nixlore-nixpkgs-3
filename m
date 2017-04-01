From: "noisecrew" <noisecrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WiFi broken in current nixos-unstable
Date: Sat, 01 Apr 2017 13:54:39 +0000
Message-ID: <24500.c290921562@nixpkgs.nixlore.dev>
In-Reply-To: <24500@nixpkgs.nixlore.dev>
References: <24500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24500#issuecomment-290921562
X-GitHub-Login: noisecrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same thing here. It was solved by first creating the vanilla **wpa_supplicant.conf** file like this:
```
ctrl_interface=/var/run/wpa_supplicant
update_config=1
```
remember that you can't even declare the **GROUP=wheel** at this file and you have to set the wheel group can change wpa_supplicant in your .nix config file. 
then reboot the system. I don't know why but **systemctl** would send the wifi service to limbo phase.
after that install the **wpa_gui** and connect to the preferred AP.  The setting would be updated on wpa config file from now on and would be the same after that until you run wpa_gui again and change it.
I worth to mention that this behaviour is not NixOS specific
