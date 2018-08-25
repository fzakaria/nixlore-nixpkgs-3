From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journal flooded with messages after every channel update
Date: Sat, 25 Aug 2018 14:54:16 +0000
Message-ID: <26093.c415974618@nixpkgs.nixlore.dev>
In-Reply-To: <26093@nixpkgs.nixlore.dev>
References: <26093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26093#issuecomment-415974618
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly confident this happens whenever the bluez package is updated: even a trivial change the package hash triggers the condition.
The configuration switch affects only these services:
```
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: bluetooth.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket
```
