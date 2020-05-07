From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix dhcpcd when mac address set
Date: Thu, 07 May 2020 21:48:46 +0000
Message-ID: <87116.r407861762@nixpkgs.nixlore.dev>
In-Reply-To: <87116@nixpkgs.nixlore.dev>
References: <87116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87116#pullrequestreview-407861762
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

eeeh… This is trying to mask a problem which we wouldn't have if we'd apply interface parameters as soon as the interfaces appear, via udev. Even if we'd merge this PR as-is and add this dependency, things could still fail during reconfiguration.

I made the scripts below scripted-networking only in https://github.com/NixOS/nixpkgs/pull/85170, as running these scripts for networkd definitely was wrong, and I was too lazy to think about how to make scripted networking better, as I mostly use the networkd codepaths, 

However, mac address and MTU should be perfectly fine configurable via a `systemd.network.links` directive even in the non-networkd case (as it's handled by udev, not networkd) since https://github.com/NixOS/nixpkgs/pull/82941.

The only line in the script that would need to be left would be the line bringing up the interface.
