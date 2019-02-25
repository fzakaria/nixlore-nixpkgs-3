From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo kate configuration.nix &` not asking for sudo permissions
Date: Mon, 25 Feb 2019 00:01:39 +0000
Message-ID: <56230.c466832257@nixpkgs.nixlore.dev>
In-Reply-To: <56230@nixpkgs.nixlore.dev>
References: <56230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56230#issuecomment-466832257
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not think this is NixOS issue, I can reproduce it on Ubuntu. Either way, you should not try to run graphical applications with `sudo`: https://wiki.archlinux.org/index.php/Running_GUI_applications_as_root

Thank you for the info.

From the archlinux page:

> Warning: All of the following methods have security implications that users should be aware of. As put by Emmanuele Bassi, a GNOME developer: "there are no *real*, substantiated, technological reasons why anybody should run a GUI application as root. By running GUI applications as an admin user you're literally running millions of lines of code that have not been audited properly to run under elevated privileges; you're also running code that will touch files inside your $HOME and may change their ownership on the file system; connect, via IPC, to even more running code, etc. You're opening up a massive, gaping security hole [...]."[1]

This is a massive design flaw in UNIX. The need for a better text editor than `nano`, combined with the absence of a default method for copying a system file to a temporary file and then edit it in a GUI pushes users in the direction of running a GUI as root. Whenever a system forces users to do something a certain way despite the obvious alternative use cases, for the sake of not potentially breaking the system, this is a sign of a bad design. A microkernel architecture would be a partial solution to what is fundamentally a design problem. It would protect the running kernel, but may not protect other programs and system files.
