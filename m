From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 13 May 2018 19:40:58 +0000
Message-ID: <33686.c388650882@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-388650882
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated this PR with *tested and working* serial for grub.

This has been tested *only* on qemu, as I do not have the hardware to test.

This has been tested with these qemu options:

 * (none) → nothing special, no serial option
 * `-serial mon:stdio` → serial
 * `-nographic -serial mon:stdio` → serial, but no graphics

In all cases, when it made sense, serial worked, graphics worked.

Fun fact, the serial and graphics menus are synchronised! This means that selecting an option in the serial console will be visible on the screen, and selecting an option in the screen will be visible on the console.

* * *

Additionally, a new option in the Quirks menu has been added for serial. This, too, has been tested with qemu, and it works.
