From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Designing a port-knocking NixOS module
Date: Wed, 22 Jul 2015 21:38:55 +0000
Message-ID: <8938.c123874507@nixpkgs.nixlore.dev>
In-Reply-To: <8938@nixpkgs.nixlore.dev>
References: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938#issuecomment-123874507
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman the idea would be that the machine doesn't have any open ports unless you "knock" properly to open them temporarily for your own IP. I'm having trouble envisioning a situation in which someone would want some ports wide open but others hidden behind port knocking. Do you have some? 

Independent of that, at a more basic level, it seems hard to ensure that the funky port-knocking `iptables` config doesn't clobber the various other `networking.firewall.*`-managed rules or vice versa.
