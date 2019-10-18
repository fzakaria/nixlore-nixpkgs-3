From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove networking.networkmanager.dynamicHosts
Date: Fri, 18 Oct 2019 13:39:05 +0000
Message-ID: <71337.c543751859@nixpkgs.nixlore.dev>
In-Reply-To: <71337@nixpkgs.nixlore.dev>
References: <71337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71337#issuecomment-543751859
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case is for development/testing. It is a very simple way to dynamically update DNS entries to point to temporary VMs and containers.

I'm completely fine with removing it from nixpkgs, if it is not wanted there. It is simple enough for me to use a local NixOS module for this.

Maybe you should just mention the `environment.etc = ...` snippet in the release notes, instead of mentioning `networking.networkmanager.appendNameservers`, since piggy-backing the already running NM-controlled `dnsmasq` instance is much easier than configure an additional one.
