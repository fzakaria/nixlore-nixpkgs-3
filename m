From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samsung M2070 still not working
Date: Sun, 03 Nov 2019 18:57:57 +0000
Message-ID: <71815.c549167482@nixpkgs.nixlore.dev>
In-Reply-To: <71815@nixpkgs.nixlore.dev>
References: <71815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71815#issuecomment-549167482
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pasqui23 <notifications@github.com> writes:
> Printing does work,but sudo scanimage -L still doesn't list I did
> succed in scanning by using an Ubuntu docker image and installing the
> samsung unified driver v1.00.36 with apt,then issuing manual scanimage

I just successfully scanned a few pages (even without restarting the
scanner).  My scanner is M2070W, not M2070.

$ nixos-version
19.09.1019.c5aabb0d603 (Loris)

$ scanimage -L
[bjnp] create_broadcast_socket: ERROR - bind socket to local address failed - Address already in use
device `smfp:usb;04e8;3469' is a Samsung  on USB Scanner

$ sudo scanimage -L
[bjnp] create_broadcast_socket: ERROR - bind socket to local address failed - Address already in use
device `smfp:usb;04e8;3469;...' is a Samsung M2070 Series on USB Scanner
