From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update cups to 2.0.2
Date: Sun, 03 May 2015 10:49:31 +0000
Message-ID: <7654.c98467470@nixpkgs.nixlore.dev>
In-Reply-To: <7654@nixpkgs.nixlore.dev>
References: <7654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7654#issuecomment-98467470
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I think he renamed `cupsd.service` to `cups.service` because our `cups-browsed.service` already used `cups.service` in the `wants` and `after` section.

@kirelagin I didn't know that Fedora, Gentoo and Debian uses `cups.service`. I renamed the service because I use some parts of the official systemd files provided by CUPS. I find it simpler to strip of `cups.org.` from the beginning of the filenames instead of strip of `cups.org.` **and** rename it to `cups.service`:

```
-r--r--r-- 4 root nixbld 113 Jan  1  1970 org.cups.cupsd.path
-r--r--r-- 2 root nixbld 227 Jan  1  1970 org.cups.cupsd.service
-r--r--r-- 4 root nixbld 116 Jan  1  1970 org.cups.cupsd.socket
-r--r--r-- 2 root nixbld 201 Jan  1  1970 org.cups.cups-lpd@.service
-r--r--r-- 4 root nixbld 115 Jan  1  1970 org.cups.cups-lpd.socket
```

but sure I can rename the service back to `cups.service` :)

I don't know the reason for the avahi stuff. All I know is that CUPS doesn't show up my printer in the web interface even if `cups-browsed` finds these printers according to the logs.

```
    printing.browsedConf = ''
      CreateIPPPrinterQueues Yes
    '';
```

This option is my current workaround. Printers found by `cups-browsed` are automatically added to CUPS. They're not in the "Discovered remote printers" section in CUPS' web interface but rather directly added to the configured printers. You can also change the configuration of these printers (e.g. PPD file) **but** as soon as the printer disappeared (e.g unplug it), CUPS will forget the printer's configuration. This option is only designed for temporary printers with automatic configuration. You don't even need a matching PPD file for the printer because it uses some kind of generic interface. However, not all printers support this method.

When I build CUPS with avahi this problem is solved. CUPS find **all** my printers and they're show up in the web interface. Printer configuration is also persistent.

I think this is the reason why Debian, Arch Linux and co build CUPS with avahi as well.
