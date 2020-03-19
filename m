From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Thu, 19 Mar 2020 00:35:51 +0000
Message-ID: <37857.c600926005@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-600926005
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your hint @sheepfleece! Unfortunately, I am still not lucky making my scanner work.

In the interactive mode, I get the error:
```
$ hp-setup -i
warning: python-dbus not installed.

HP Linux Imaging and Printing System (ver. 3.19.6)
Printer/Fax Setup Utility ver. 9.0

...

(Note: Defaults for each question are maked with a '*'. Press <enter> to accept the default.)


--------------------------------
| SELECT CONNECTION (I/O) TYPE |
--------------------------------

  Num       Connection  Description
            Type
  --------  ----------  ----------------------------------------------------------
  0*        usb         Universal Serial Bus (USB)
  1         net         Network/Ethernet/Wireless (direct connection or JetDirect)

Enter number 0...1 for connection type (q=quit, enter=usb*) ? 1

Using connection type: net

error: No device selected/specified or that supports this functionality.
```
There seemed to be more luck when passing the printer's ip to `hp-setup`:
```
$ hp-setup -i 172.16.3.1
warning: python-dbus not installed.

HP Linux Imaging and Printing System (ver. 3.19.6)
Printer/Fax Setup Utility ver. 9.0

...

(Note: Defaults for each question are maked with a '*'. Press <enter> to accept the default.)


Setting up device: hp:/net/Officejet_Pro_8600?ip=172.16.3.1



---------------------
| PRINT QUEUE SETUP |
---------------------


please enter a name for this print queue (m=use model name:'Officejet_Pro_8600'*, q=quit) ? q
OK, done.

# I tried it with "hp:/net/Officejet_Pro_8600?ip=172.16.3.1" as well...
$ scanimage --device "hpaio:/net/Officejet_Pro_8600?ip=172.16.3.1" -L
device `v4l:/dev/video0' is a Noname FaceTime HD Camera (Built-in):  virtual device
```
Same result using `sudo`. My current user is in following groups:
```
$ groups
users wheel audio scanner vboxusers docker
```
Currently using NixOS 19.09 stable channel. My printing.nix file looks like this:
```
{ config, pkgs, ...}:

{

  services.printing = {
    enable = true;
    drivers = [ pkgs.hplipWithPlugin ];
  };

  hardware = {
    printers.ensurePrinters = [{
      name = "pr-hp-chr";
      location = "Home Office";
      description = "HP Officejet Pro 8600 Plus";
      deviceUri = "socket://pr-hp-chr";
      model = "drv:///hp/hpcups.drv/hp-officejet_pro_8600.ppd";
      ppdOptions = {
        "PageSize" = "A4";
        "Duplex" = "DuplexNoTumble";
        "InputSlot" = "Tray2";
        "ColorModel" = "RGB";
        "MediaType" = "Plain";
        "OutputMode" = "Normal";
        "OptionDuplex" = "True";
      };
    }];

    sane = {
      enable = true;
      extraBackends = [ pkgs.hplipWithPlugin ];
    };
  };
}
```
