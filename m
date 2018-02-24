From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Sat, 24 Feb 2018 18:52:27 +0000
Message-ID: <35127.c368250604@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-368250604
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more testing in a more complex scenario and found a few snags in the current implementation, I originally wanted to attach tap (using `virtual=true` and `virtualType=tap`) devices to the bridges (in vlans) and assign IP to them, but this does not work [see here](http://docs.openvswitch.org/en/latest/faq/issues/). Instead, we should let openvswitch create the interfaces (which is what `type=internal` does) and assign IP addresses on those interfaces.

I worked on a new implementation:
- I needed to add `before` dependency to `network-addresses-${i}.service` for all internal interfaces because otherwise, ip address assignment failed (`Cannot find device` in the start script for addresses).
- I removed the IPsec related config options (which referenced the script that was removed in 2.8)
- I added an schema upgrade script in ovsdb (I got warnings when testing after upgrade to 2.8)
- the binding to the subsystem devices was killing the service upon startup (during the pre-start), so I removed it for now. I don't think systemd supports binding to the subsystem when your are deleting/creating said device. Perhaps we should split the service (with creation of the bridge in a separate unit)

I have a couple of questions still:
- Openvswitch 2.9 is out, should I push the upgrade as well ?
- I saw `db = pkgs.stdenv.mkDerivation {` in openvswitch.nix, but I don't think it's used for the database (I am not sure though)
- What about `subsystemDevice` binding ?

I will push the upgrade soon (after some more testing on my side).
