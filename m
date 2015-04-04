From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Sat, 04 Apr 2015 14:08:01 +0000
Message-ID: <7132.c89584177@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-89584177
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we know:
- 14.12 x86_64 UEFI fails
- 14.12 x86_64 Bios succeeds
- master x86_64 UEFI fails
- ChakraOS UEFI succeeds

When the system fails, it doesn't freeze completely (Ctrl+Alt+Delete still works). So I'm assuming systemd is still working and there is no (hidden) kernel panic.

I presume you do enter gummiboot (the boot menu before the system starts). In there, you can press `e` to temporarily alter the kenel command-line. Can you add `debug` to the end of that line?

If you boot with this change, it'll show debug information from both systemd as well as the kernel. Hopefully it'll give some better understanding to the problem.
