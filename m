From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos testing for NetworkManager
Date: Tue, 15 Oct 2019 02:49:32 +0000
Message-ID: <71151.c542012283@nixpkgs.nixlore.dev>
In-Reply-To: <71151@nixpkgs.nixlore.dev>
References: <71151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71151#issuecomment-542012283
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. While developing tests for the multipath TCP module https://github.com/NixOS/nixpkgs/pull/59342 I was surprised to see no networkmanager module.
I had some difficulties with the nixos test infrastructure at first because the test infra will by default install a slirp interface (config.virtualisation.qemu.networkingOptions) and it messed up the interface naming. Like I would clear config.virtualisation.qemu.networkingOptions but interfaces would still be named starting from `eth1` instead of `eth0`.
Just thought I would mention it in case the brave soul writing the test is interested in multihoming. 
(but that's more a concern I have with the test infra).
