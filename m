From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Thu, 10 Oct 2019 04:23:30 +0000
Message-ID: <69559.c540347421@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540347421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace thanks for pointing me to this issue [from discourse](https://discourse.nixos.org/t/firefox-doesnt-show-my-printers-anymore/4313). I'm trying to track this down. It seems cups support is enabled by default for Linux systems:

https://github.com/NixOS/nixpkgs/blob/ea79abaaa3a45774ce7713c4d5cf2cdd36e0cfb8/pkgs/development/libraries/gtk/2.x.nix#L4

However, I've found this interesting Link:

https://wiki.debian.org/CUPSDriverlessPrinting#CUPS_2.2.4_and_the_GTK_Print_Dialog

@wkral do you use a driverless printer setup with cups? I get the following error in CUPS' web interface when adding a printer with a certain PPD file:

![Unable to copy PPD file.](https://user-images.githubusercontent.com/10998835/66538485-1377c380-eb14-11e9-8f4b-a30f36a16cc5.png)

The [Arch wiki points](https://wiki.archlinux.org/index.php/CUPS/Troubleshooting#Unable_to_locate_PPD_file) that this issue is a cause of nss-mdns not configured properly. Although I'm rather sure nss-mdns is configured properly on my machine (as a proof, cups does find my network printer) this troubleshooting hint indicates the debian's wiki page statement:

> The print dialog of GTK applications such as firefox and evince does not function in the same way as the Qt and Libreoffice dialogs. It obtains queue and printer information directly from DNS-SD broadcasts and not through CUPS, so it has no knowledge of what CUPS 2.2.4 and later are capable of doing.

Is correct.

Anyway, I didn't figure out yet why / how editing `cups-browsed.conf` should solve this as debian's wiki explains. I tries using either both / one of:

```nix
  services.printing.browsedConf = ''
    CreateIPPPrinterQueues driverless
    CreateRemoteCUPSPrinterQueues No
  '';
```

But it didn't make any difference.
