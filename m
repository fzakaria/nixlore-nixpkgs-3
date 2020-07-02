From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Thu, 02 Jul 2020 23:05:58 +0000
Message-ID: <84221.c653254496@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#issuecomment-653254496
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I wrote this code I didn't have in mind, that there may be bridges in networks without a DHCP server. So I agree the error message could have addressed that use case better.

Still I think this assertion makes things better.

- You may not need DHCP on your bridge, but if there was a DHCP server running in that network, it would have leased an IP to your bridge pre-20.03 and would have stopped doing so post-20.03. It's impossible to tell wether you actually need DHCP at eval/buildtime. In my case where I needed DHCP, it locked me out of my machine.
- `networking.useDHCP` is messy and should be further deprecated for edge cases like this. It relies on `dhcpcd`s internal distinction between "interfaces" and "not-interfaces" and as we've seen this actually *changes* between versions.

> DHCP was not involved with my bridge, and I'm fine with it not being involved with my bridge, but I can't simply say "DHCP all the things" and move along as I could before.

I agree that it would be nice to have a "DHCP all the things" NixOS option, but only if it would work on eval time. This is not possible atm, as we never know wether `networking.interfaces` contains all the interfaces on the running system. So we have to rely on a program that is out of our control and has to run on run time. Too unstable for DHCP imho.

Edit: @worldofpeace I just noticed that this commit wasn't forwardported to `master`. Could you do that? I guess improving the error message could be done in a separate PR, this one was already reviewed and approved.
