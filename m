From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Wed, 18 May 2022 19:28:52 +0000
Message-ID: <84105.c1130423390@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-1130423390
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, has there been any updates on starting a serial getty?

I am not getting a serial getty despite having this:
```
    boot.kernelParams = [ "console=ttyS0,115200" "console=tty0" ];
```
But in any case, I would like to have additional serial gettys on serial ports that are not included in the above `kernelParams`.  Options?

Some context:
- I am generating an .iso image that needs these serial capabilities.
- An embedded device will boot this iso image for software installation.  It does have video/usb, but we'd like to be able to use a serial port too.

EDIT:  I just spotted the right bits above, so I am set!

```
    systemd.services."serial-getty@ttyS0" = {
      enable = true;
      wantedBy = [ "getty.target" ]; # to start at boot
      serviceConfig.Restart = "always"; # restart when session is closed
    };

    systemd.services."serial-getty@ttyS2" = {
      enable = true;
      wantedBy = [ "getty.target" ]; # to start at boot
      serviceConfig.Restart = "always"; # restart when session is closed
    };
```
