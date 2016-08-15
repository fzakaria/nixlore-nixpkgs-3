From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Mon, 15 Aug 2016 00:21:53 +0000
Message-ID: <12895.c239708625@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239708625
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xorg starting fine on 99cb230! Thank you!

Most things seem to be working normally including Chromium & Skype.

So far only thing I've noticed is that `vboxnet0.service` has been acting up. It crashed on first boot, then I was able to restart it. But it worked fine on second boot. I would probably not even had mentioned this if it wasn't for the fact that it had also crashed with the same error message the previous time that I tried this PR.

`journalctl -u vboxnet0.service` shows errors messages:

```
-- Reboot --
Aug 15 00:56:53 hostname systemd[1]: Starting VirtualBox vboxnet0 Interface...
Aug 15 00:56:53 hostname vboxnet0-start[808]: VBoxManage: error: Failed to create the VirtualBox object!
Aug 15 00:56:53 hostname vboxnet0-start[808]: VBoxManage: error: Code NS_ERROR_FACTORY_NOT_REGISTERED (0x80040154) - Class not registered (extended info not available)
Aug 15 00:56:53 hostname vboxnet0-start[808]: VBoxManage: error: Most likely, the VirtualBox COM server is not running or failed to start.
Aug 15 00:56:53 hostname systemd[1]: vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
Aug 15 00:56:53 hostname systemd[1]: Failed to start VirtualBox vboxnet0 Interface.
Aug 15 00:56:53 hostname systemd[1]: vboxnet0.service: Unit entered failed state.
Aug 15 00:56:53 hostname systemd[1]: vboxnet0.service: Failed with result 'exit-code'.
```

(I have `virtualisation.virtualbox.host.enable = true;`)
