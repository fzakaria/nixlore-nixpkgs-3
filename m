From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Mon, 01 Jul 2024 14:14:43 +0000
Message-ID: <78535.c2200268221@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2200268221
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that my solution works. So:

1. add the printer manually
2. grab the generated ppd from /var/lib/cups/ppd
3. add the following to your config:

```nix
services.printing.enable = true;

services.printing.drivers = lib.singleton (pkgs.linkFarm "drivers" [
  { name = "share/cups/model/myprinter.ppd";
    path = ./myprinter.ppd;
  }
]);

hardware.printers.ensurePrinters = [
  { name        = "my-printer";
    description = "some random printer";
    location    = "at home";
    deviceUri   = "ipps://my-printer.local:631/ipp/print";
    model       = "myprinter.ppd";
  }
];
```
