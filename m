From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while starting bluetooth service
Date: Sun, 06 May 2018 02:28:01 +0000
Message-ID: <39937.c386848884@nixpkgs.nixlore.dev>
In-Reply-To: <39937@nixpkgs.nixlore.dev>
References: <39937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39937#issuecomment-386848884
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to manually power up the device using ```hciconfig``` (which is indeed no longer part of bluez). You can simply use:

```
hardware.bluetooth.powerOnBoot = true;
```

Which is already the default.
