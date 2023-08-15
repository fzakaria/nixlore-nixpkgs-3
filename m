From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Tue, 15 Aug 2023 05:33:49 +0000
Message-ID: <32555.c1678447958@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-1678447958
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that with EFI, modern linux will show the BGRT logo (e.g. manufacturer logo) until something needs to be printed to the fbcon.

So, one way to solve/workaround the problem here is to use `[ "console=tty2" ]`, or using `[ "fbcon=vc:2-6" "console=tty0" ]`.

I haven't re-verified the former (using tty2) since a long while, but that will allow a normal fbcon to exist there with a getty, so that may not be sufficient.

As for the latter solution (using fbcon=vc:2-6), this is removing fbcon from VT1, so in other word `ctrl+alt+f1` goes to a VT with nothing on it. So the BGRT will be present until something graphical takes over. My boots are entirely text-free. With the recently added grub changes, they are also flicker-free where possible (with `boot.loader.grub.timeoutStyle = false; `).

Briefly: two solutions:

 - Don't print to tty1/default VT's fbcon
 - Don't have an fbcon on VT1 (default VT)
