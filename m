From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox/unfree ATI drivers: Segementation fault
Date: Tue, 16 Feb 2016 03:24:38 +0000
Message-ID: <12893.c184497287@nixpkgs.nixlore.dev>
In-Reply-To: <12893@nixpkgs.nixlore.dev>
References: <12893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12893#issuecomment-184497287
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
I thought we got all that fixed and merged into unstable?
```

We did. And it has been merged. And it does work. I tested it 4 days ago. I have an AMD Radeon HD 7950 desktop card I am testing with which works with the current version with direct rendering.
I suspect that you may have some exotic condition or configuration because it does work.

I have been re-working fglrx into a new package. If you would like to try it please pull https://github.com/heydojo/nixpkgs/tree/amd-nonfree--testing-r1
Currently all of the heavy lifting is done and I am now in the process of adding laptop/acpi support and configuration (ati-config) support (both are absent as yet.)

To use the new driver:

```
services.xserver.videoDrivers = [ "amd-non-free" ];
```

instead of:

```
services.xserver.videoDrivers = [ "ati_unfree" ];
```

and there is no need to set hardware.opengl.driSupport32Bit = true; in configuration.nix.
P.S. You can go upto kernel 4.4 with this driver.

This driver does not need merging if it does work for you, I have no intention of proposing it for review until xserver 1.18 support lands in fglrx and I have added the rest of the features I want to add.
I am posting it here for you to test, should you want to. In the hope that it may solve your issue.
Good luck. :)
