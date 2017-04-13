From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer: No GSettings schemas are installed on the system
Date: Thu, 13 Apr 2017 17:48:31 +0000
Message-ID: <24880.c293973094@nixpkgs.nixlore.dev>
In-Reply-To: <24880@nixpkgs.nixlore.dev>
References: <24880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24880#issuecomment-293973094
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace` gives following:
```
deepfire@andromedae:~$ strace -f system-config-printer 2>scf.strace
No ID match for device ipp://printer:631/ipp:
MFG:Generic;MDL:Printer;DES:Generic Printer;
Using drv:///cupsfilters.drv/textonly.ppd (status: 3)

### ..try to add printer, and make it crash, then:

Trace/breakpoint trap
deepfire@andromedae:~$ ag compiled scf.strace
32309:[pid  4424] open("/run/current-system/sw/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
32310:[pid  4424] open("/nix/var/nix/profiles/default/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
32311:[pid  4424] open("/home/deepfire/.nix-profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
32312:[pid  4424] open("/run/opengl-driver/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
```
