From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Sat, 25 May 2019 09:41:17 +0000
Message-ID: <61851.c495897249@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-495897249
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be a full system freeze?

Yeah, most likely. Caps lock not working is already a pretty strong sign (I only experienced one case where the kernel was still running), and the fans starting up confirms it (CPU in an infinite loop).

Unfortunately this makes it very hard to find the cause (the relevant log entries are usually lost as they cannot be saved). I had problems like this on my previous laptop due to a buggy graphics driver (but in my case it could take several days until a freeze).

Finding the cause would require configuring a lookup-watchdog (https://www.kernel.org/doc/Documentation/lockup-watchdogs.txt), to make the kernel panic upon detection, and load a panic kernel (`kexec --load-panic`) before it occurs. Then your system should "reboot" after a few seconds (10-20, depending on the configuration) and you can dump the whole memory from the point of the crash with the new kernel. There should be quite some documentation available but it isn't fun... :o

Good luck in case you want to give it a try ;)
