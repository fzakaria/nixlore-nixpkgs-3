From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Thu, 15 Sep 2022 16:38:28 +0000
Message-ID: <78535.c1248349138@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-1248349138
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I also got bitten by this a while ago (so that is part of the reason why I don't use declarative printer management… too bad). In my case I was not using everywhere but a network printer based on `dnssd`:
```
  # It works fine, but it always try to reinstall the printer, even if we are not on the network...
  # So it breaks the switch.
hardware.printers.ensureDefaultPrinter = "MyLabPrinter";
hardware.printers.ensurePrinters = [
  {
    name = "MyLabPrinter";
    # Get this from "lpinfo -v" (or use localhost:631 the printers are the good ones)
    deviceUri = "dnssd://25-26%2F103%20MFP%20MyLab%20(color)%20%40%20cups._ipp._tcp.local/cups?uuid=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxx";
    # the path should be the the directories below $out/share/cups/model/
    # /nix/store/z0h1jwqw1k8pllkkvgpcqghwsgj1fz3m-hplip-3.19.1/share/cups/model/HP/hp-pagewide_color_e77650-e77660-ps.ppd.gz
    # To get the full list of drivers:
    # lpinfo -m | grep 77660
    # HP/hp-pagewide_color_765-ps.ppd.gz HP PageWide Color E77650-E77660 Postscript
    # HP/hp-pagewide_color_e77650-e77660-ps.ppd.gz HP PageWide Color E77650-E77660 Postscript
    # Only the 'second' driver has stapler enabled.
    model = "HP/hp-pagewide_color_e77650-e77660-ps.ppd.gz";
    location = "Printer_MyLab";
    ppdOptions = {
      PageSize = "A4";
    };
  }
];
```
Also, if PPD files are going to be deprecated in CUPS, how can we use advanced functionalities not provided by IPP everywhere?
