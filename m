From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Tue, 22 Dec 2020 08:54:20 +0000
Message-ID: <73095.c749427489@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-749427489
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think udev-settle can be removed from dhcpcd: it was introduced to compesate for https://github.com/NixOS/nixpkgs/pull/44524, but dhcpcd is not ordered `Before` network.target anymore.
I tried removing the udev-settle dependency and running
```
nix-build -A nixosTests.predictable-interface-names --check --keep-failed
```
in a loop and it's always succeeding.

EDIT:

It seems https://github.com/NixOS/nixpkgs/pull/79532 is the reason for the success. So yes, I think the (terrible) udev-settle hack can be safely removed from networkd and dhcpcd.
