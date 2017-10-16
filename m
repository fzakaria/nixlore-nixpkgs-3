From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireless interface not showing up for ralink usb
Date: Mon, 16 Oct 2017 14:43:27 +0000
Message-ID: <30422.c336908944@nixpkgs.nixlore.dev>
In-Reply-To: <30422@nixpkgs.nixlore.dev>
References: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422#issuecomment-336908944
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the problem is the RT800USB driver does not include support for the RT5370 by default; It has to be enabled explicitly (since only the RT2800USB_RT55XX option is enabled by [default](https://github.com/NixOS/nixpkgs/blob/release-17.09/pkgs/os-specific/linux/kernel/common-config.nix#L435)). Along with `boot.kernelModules = [ "rt2800usb" ];` you'll need something like this:

```
nixpkgs.config.packageOverrides = pkgs:
  { linux_4_9 = pkgs.linux_4_9.override {
      extraConfig =
        ''
          RT2800USB_RT53XX y
        '';
    };
  };
```
What that does is override the NixOS kernel package so that you can set custom kernel configuration options, this this case adding support for the RT5370 to the RT800USB driver. Just make sure you check your kernel version with `uname -a`; it could be 4.9 or 4.13.

You can see all the driver's configuration options here: https://github.com/torvalds/linux/blob/master/drivers/net/wireless/ralink/rt2x00/Kconfig#L175 and how to enable kernel options as shown above here: https://nixos.org/nixos/manual/index.html#sec-kernel-config
