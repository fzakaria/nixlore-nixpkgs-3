From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Sun, 03 Jun 2018 15:00:56 +0000
Message-ID: <35841.c394168244@nixpkgs.nixlore.dev>
In-Reply-To: <35841@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#issuecomment-394168244
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for including the changes I made here for the assertions !

For the vlan part:

In `genericConfig`, I (conditionally) define the sub-attribute `networkConfig.LinkLocalAddressing = "no";`. When using an interface (say eth0) and configuring an address (using networkd), it works as expected. But when I define a vlan on eth0 (say eth0.100), and assign an address to eth0.100, then I get an error (`.networkConfig.IPv6AcceptRA' is defined multiple times`)

This is because vlans have a dependency on the physical interface that triggers `genericNetwork` on eth0. Since it is already used by the configuration of the address on eth0, it triggers a conflict. What I don't understand is why this attribute is not merged by nix ?
