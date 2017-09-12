From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Tue, 12 Sep 2017 10:14:24 +0000
Message-ID: <29019.c328808392@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-328808392
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a recollection of that if a `/boot` mountpoint is specified incorrectly, the system seemingly boots to the terminal successfully, but once the mount unit times out, it throws you to emergency mode. I thought that would imply that there is a `Requires` dependency but no `After` dependency from `boot.mount` -> `multi-user.target`. But admittedly I am not too familiar on the finer points of unit ordering on systemd. 

But now that I look at the error again:
````
Sep 05 07:50:12 nixus systemd[1]: boot.automount: Got automount request for /boot, triggered by 3972 (pbxy00fxvjniqw4)
Sep 05 07:50:12 nixus systemd[1]: Mounting EFI System Partition Automount...
````
It looks like it's coming from an auto-generated automount unit, not from something in `fileSystems."/boot"` at all...
