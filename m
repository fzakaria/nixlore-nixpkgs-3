From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos tests fails depending on its name
Date: Tue, 30 Jan 2018 23:25:44 +0000
Message-ID: <34393.c361769526@nixpkgs.nixlore.dev>
In-Reply-To: <34393@nixpkgs.nixlore.dev>
References: <34393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34393#issuecomment-361769526
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I think, after all, it _might_ be related to the length of the name. According to http://man7.org/linux/man-pages/man7/unix.7.html the max length of a path to a Unix domain socket is 108 bytes. With the test name:

> run-predictableInterfaceNames-predictable-with-networkd

under Nix 1.11.16 the path to the socket is 113 bytes long:

> /tmp/nix-build-vm-test-run-run-predictableInterfaceNames-predictable-with-networkd.drv-0/vm-state-machine/monitor

and indeed, deleting 5 random bytes from the name appears to fix the issue for me.

It's unclear why a different error is triggered with the much longer name `blah....` and doesn't occur without sandboxing?
