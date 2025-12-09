From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Tue, 09 Dec 2025 04:24:07 +0000
Message-ID: <72580.c3630217571@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-3630217571
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `nftables` also [does not recognize] `altname`s. [`systemd.link`] can be used to rename interfaces based on e.g. their MAC address and deal with otherwise unpredictable [predictable interface names].

I am also observing some issue wherein the veth simply never comes `UP`, something nasty/racy is happening between systemd and the kernel due to how nixos-containers is implemented, maybe this could be reproduced in a NixOS test.

See also #69414.

[does not recognize]: https://bugzilla.redhat.com/show_bug.cgi?id=2064412
[`systemd.link`]: https://www.freedesktop.org/software/systemd/man/latest/systemd.link.html
[predictable interface names]: https://www.freedesktop.org/wiki/Software/systemd/PredictableNetworkInterfaceNames/
