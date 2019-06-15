From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable grub debug output by default
Date: Sat, 15 Jun 2019 17:13:03 +0000
Message-ID: <62905.c502383670@nixpkgs.nixlore.dev>
In-Reply-To: <62905@nixpkgs.nixlore.dev>
References: <62905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62905#issuecomment-502383670
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear in what way this is printed, from my research, it might expect to be printed to a serial port. I haven't been able to find documentation as [apparently some of these things are willfully undocumented](https://lists.gnu.org/archive/html/grub-devel/2010-06/msg00139.html).

Configuring it to use debug print by default is probably a bad idea. The main issue would be the firehose of debugging text, which is not necessarily helpful.

Another issue, yet untested, is that when grub prints things, like error messages, it will do it in an intrusive way. When developing the installer image's boot menu, I found out that *any* error print in their script will pause the menu to show you the errors, even if they are expected and benign under `if`conditionals. **If** they are printed using the same system, it would likely be an issue to users.

What could be done, instead, is to simplify installation of a debug-enabled grub to the system. Either as configured in the NixOS configuration, or even out-of-band by replacing a Grub from the ESP/legacy offsets. (The latter allowing one not to mount a complex system in the installer only to switch to debug mode.)
