From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable storage units when available
Date: Sun, 27 Dec 2026 08:35:46 +0000
Message-ID: <607700.c8116010040@nixpkgs.nixlore.dev>
In-Reply-To: <607700@nixpkgs.nixlore.dev>
References: <607700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607700#issuecomment-8116010040
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227083546.1gsRXa8XzEmOKuqgqpPg-lTx8goSlZife7rFzzN7yV4@z>

> Do you think it would be a good idea for us to start making sure to add tests for new systemd features like this?

Yeah, makes sense

> I'm not actually sure this will work as-is

Good catch; I've tested the vmspawn integration but not the `mount.storage` stuff.
That will need a systemd patch; I'll make a new PR targeting staging and wait for that (since it looks like homed also references `/bin/mount`).

Edit: systemd/systemd#45656
