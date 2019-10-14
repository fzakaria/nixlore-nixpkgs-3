From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various software refuses to bind to it's listenaddress
Date: Mon, 14 Oct 2019 17:05:21 +0000
Message-ID: <71106.c541798684@nixpkgs.nixlore.dev>
In-Reply-To: <71106@nixpkgs.nixlore.dev>
References: <71106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71106#issuecomment-541798684
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Could you show your `networking` config section of your nixos configuration? I'm kind of surprised it generated a file with `DHCP=yes` on all interfaces.    I thought we removed this from `19.09`. It should've given you an evaluation error.   I wonder if this is also what is causing the issues.  Asking for a DHCP lease on loopback is a bit weird.

as per release notes:

> The networking.useDHCP option is unsupported in combination with networking.useNetworkd in anticipation of defaulting to it by default. It has to be set to false and enabled per interface with networking.interfaces.<name>.useDHCP = true;

The origianl PR:
https://github.com/NixOS/nixpkgs/pull/69302
