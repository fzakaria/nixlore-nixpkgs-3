From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Mon, 27 Feb 2017 14:12:27 +0000
Message-ID: <22401.c282731312@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-282731312
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how the `udev` rules in `supplicant` _should_ work is by firing on the first match:
* match the device on the device name
   -> start a supplicant with the associated configuration for that device
* match the device on the device type WLAN/LAN
   -> start a supplicant with the general configuration of WLAN/LAN devices (again, one supplicant is started for each WLAN/LAN device)

What if we put the configuration option for the per-device supplicant under `networking.interfaces.<name?>.supplicant`, and the configuration option for the group of WLAN devices under `networking.wireless`?

That way we could keep the per-device configuration option, could have a clear deprecation strategy for the current `networking.supplicant.<name?>` configuration options from `supplicant`, and keep the `networking.wireless` configuration option for setting the default configuration for all wireless interfaces?

The reason I'm hesitating a bit is because there seems to be an unresolved issue with supplicants that are configured in `supplicant` not restarting properly after a suspend-resume cycle. So if we want to settle for the udev-based approach, then we would have to debug that problem properly!

@globin What do you think?
