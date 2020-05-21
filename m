From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.4.1 -> 1.4.2
Date: Thu, 21 May 2020 16:47:49 +0000
Message-ID: <88506.c632218227@nixpkgs.nixlore.dev>
In-Reply-To: <88506@nixpkgs.nixlore.dev>
References: <88506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88506#issuecomment-632218227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# fwupdmgr --version
client version:	1.4.2
compile-time dependency versions
	gusb:	0.3.3
	efivar:	37
daemon version:	1.4.2
# fwupdmgr refresh --force
Fetching signature https://cdn.fwupd.org/downloads/firmware.xml.gz.jcat
Downloading…             [***************************************]
Fetching metadata https://cdn.fwupd.org/downloads/firmware-00543-stable.xml.gz
Downloading…             [***************************************]
Successfully downloaded new metadata: 5 local devices supported
# fwupdmgr update
• Thunderbolt Controller has the latest available firmware version
• Embedded Controller has the latest available firmware version
Upgrade available for Intel Management Engine from 184.70.3626 to 184.77.3664
20KH006MGE must remain plugged into a power source for the duration of the update to avoid damage. Continue with update? [Y|n]: y
Downloading 184.77.3664 for Intel Management Engine...
Fetching firmware https://fwupd.org/downloads/e7bb27e5d997e02b3516e61477563fa1b1a1af47fb7d3129568ca37989082c1d-Lenovo-ThinkPad-X1Carbon6th-ConsumerMEFirmware-11.8.77.3664.cab
Downloading…             [***************************************]
Decompressing…           [***************************************]
Authenticating…          [***************************************]
Updating Intel Management Engine…                                ]
Scheduling…              [***************************************]
Successfully installed firmware
• SAMSUNG MZVLB1T0HALR-000L7 has the latest available firmware version
Upgrade available for System Firmware from 0.1.46 to 0.1.48
20KH006MGE must remain plugged into a power source for the duration of the update to avoid damage. Continue with update? [Y|n]: y
```

It adds the capsules, then boots into the normal system, where fwupd tells me to apply the very same updates again.

Seems to be https://github.com/fwupd/fwupd/issues/2118.
