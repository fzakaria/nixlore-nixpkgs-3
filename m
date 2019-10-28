From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 28 Oct 2019 13:53:45 +0000
Message-ID: <71684.c546956477@nixpkgs.nixlore.dev>
In-Reply-To: <71684@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#issuecomment-546956477
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot from my side too :-) IMHO, it's much more readable, and seems better refactorable, if we reuse some of the harness if we ever do NixOS Container-based tests (or use lighter hypervisors).

piggy-backing on the existing code, @adisbladis and I thought about forwarding the dbus system bus to the host, to do all systemd related things via `pystemd`
.
This should offer a more native way to interact with systemd instead of parsing command output, and provide a more native way to wait for targets to be reached and inspect unit states.

There's a WIP at https://github.com/flokli/nixpkgs/tree/integration-test-python-pystemd, but I somehow couldn't get the serial to work - if anybody has an idea on how to fix this, highly appreciated ;-)
