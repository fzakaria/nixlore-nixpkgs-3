From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: various commands broken by .py wrapping
Date: Fri, 20 Oct 2017 05:37:27 +0000
Message-ID: <24263.c338110684@nixpkgs.nixlore.dev>
In-Reply-To: <24263@nixpkgs.nixlore.dev>
References: <24263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24263#issuecomment-338110684
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I cannot reproduce either.

In my case however, it turns out that my printer (LaserJet Pro MFP M125nw) requires a binary plug-in, which `hp-setup` automatically tries to download by invoking `hp-plugin`, and it is this downloading step that fails for me:

```
HP Linux Imaging and Printing System (ver. 3.16.5)
Plugin Download and Install Utility ver. 2.1

Copyright (c) 2001-15 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

Checking for network connection...                                                                                                                                                Downloading plug-in from: 
sh: lsb_release: command not found
warning:  distro is not found in AUTH_TYPES                                                                                                                                    error: GPG command not found
```

For now I am just using a VirtualBox image of Ubuntu to get around this, but maybe my data point can still help someone.
