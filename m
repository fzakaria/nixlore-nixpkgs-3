From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 06 Sep 2019 08:26:36 +0000
Message-ID: <65069.c528763043@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-528763043
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
    udev.extraRules = ''
        SUBSYSTEMS=="usb", ATTRS{idVendor}=="04a9", ATTRS{idProduct}=="26da", ATTRS{serial}=="<your serial>", SYMLINK+="usb/lbp3010", GROUP="lp"
    '';
```
and you can get your serial number with
```
udevadm info -a -n /dev/usb/lp0 | grep '{serial}'
```
