From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Mon, 23 Nov 2015 11:09:35 +0000
Message-ID: <11197.c158906306@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158906306
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to enable ModemManager manually as well using `systemd.services.ModemManager.enable = true`, otherwise my built-in modem wouldn't show up in nm-applet.

This is on a Lenovo T450s:

```
$ lsusb | grep Ericsson
Bus 001 Device 081: ID 0bdb:193e Ericsson Business Mobile Networks BV
```
