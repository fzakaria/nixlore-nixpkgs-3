From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: change serial bit rate to 115200
Date: Thu, 28 Mar 2019 21:20:52 +0000
Message-ID: <58196.c477775550@nixpkgs.nixlore.dev>
In-Reply-To: <58196@nixpkgs.nixlore.dev>
References: <58196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58196#issuecomment-477775550
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not very familiar with this, what is the biggest worry with this change? Different hardware?

Yes. In particular, there might be hardware which doesn't support 115200, and so upon attempting to install NixOS might result in either not being able to serial connect, or even failure. That said, other distros have chosen 115200, and pySerial reports 115200 as being well supported on all platforms:

> The parameter baudrate can be one of the standard values: 50, 75, 110, 134, 150, 200, 300, 600, 1200, 1800, 2400, 4800, 9600, 19200, 38400, 57600, 115200. These are well supported on all platforms.
-- https://pyserial.readthedocs.io/en/latest/pyserial_api.html

> what does "observed that syslinux was available over serial at 115200n8" mean and how do I check that?

1. You'll need two machines with serial ports (e.g. an RS232 port):
    1. one to plug the installer USB in, which I'll call the installer
    2. one to serial connect to the installer (to view the boot/installation happen over serial), which I'll call the viewer.
2. Connect the installer and the viewer via a null serial cable.
3. On the viewer, execute `picocom -d 115200 /dev/ttyS0`
4. Plug the installer USB into the installer.
5. Power on the installer.
6. On the viewer's picocom, you should see the installer booting (the same thing you'd see if you'd plugged a monitor into the installer)

If this patch works, then when the installer gets to the bootloader, you should see the bootloader. Prior to this patch, you would not see the bootloader.

That's the entirety of the patch.

If you continue the installation boot, the systemd service starting won't appear on the viewer's picocom (that is another problem to be addressed in https://github.com/NixOS/nixpkgs/issues/58198 ), but after 1-2min you'll get the usual installation root shell, which should be displayed on the viewer's picocom.
