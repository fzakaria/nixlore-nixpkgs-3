From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-musl build and avoid leaking build bash, add maintainer
Date: Fri, 01 Jan 2027 16:06:44 +0000
Message-ID: <593013.c8285113200@nixpkgs.nixlore.dev>
In-Reply-To: <593013@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013#issuecomment-8285113200
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101160644.0apzklpvaog93dV_tx3CjbieFWaW7H1TE0ukFRIB0UE@z>

> Appalled that the package is orphaned. Please consider adopting.

I think it's sad, but very understandable.

- it's a load-bearing piece that ppl might not want to mess around with too much (the installer is built around it)
- it has a history of problematic version updates
- installation is handled by [a big Perl script](https://github.com/NixOS/nixpkgs/blob/41b72d71dcd37218ba49ae26e11612cbf2e44417/nixos/modules/system/boot/loader/grub/install-grub.pl) with behavioural quirks (#317026)
- plenty of ppl are more interested in the new & shiny boot options with less platform support (systemd-boot, limine)
- the package is also currently outdated (#567181) and [vulnerable](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+state%3Aopen++grub+label%3A"1.severity%3A+security")

That's kind of a hard sell…

@Moraxyc Are you *absolutely sure* that you want to pick up maintenance here?
