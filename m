From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: fails non-deterministically with predictable interface names
Date: Sat, 21 Apr 2018 19:09:42 +0000
Message-ID: <39069.c383320987@nixpkgs.nixlore.dev>
In-Reply-To: <39069@nixpkgs.nixlore.dev>
References: <39069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39069#issuecomment-383320987
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some tests, here's what I think is happening: Stage 1 `udev` discovers and adds the network interfaces with their original `ethX` names. Renaming doesn't happen until stage 2. But `networkd` tries to configure all interfaces it finds, so there's a race condition between stage 2 `udev` and `networkd`.

This can be (sort of) "solved" by an ugly hack: Add `ExecStartPre=sleep 5` to `networkd` to allow time for renaming. Fixes the test but slows down the boot and still does not guarantee success.

A better solution might be to let stage 1 `udev` rename the interfaces. I tried but haven't quite figured out how to do this. We might try to go back to the upstream way of predictable interface names controlled by the `net.ifnames` kernel boot option. 

@shlevy maybe you can help? (I found your f7563698dfcc4621cc996142b046c6a4941e68ec from a long time ago, which was reverted after a few days)
