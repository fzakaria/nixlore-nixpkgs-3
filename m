From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.keymap.dvp test blocks channel update
Date: Wed, 06 Jun 2018 08:13:14 +0000
Message-ID: <41538.c394982357@nixpkgs.nixlore.dev>
In-Reply-To: <41538@nixpkgs.nixlore.dev>
References: <41538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41538#issuecomment-394982357
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I haven't been notified about the [changes](https://github.com/NixOS/nixpkgs/commit/84a6e18947fe961e97173f031318cd6111a43949) of the keymap tests :unamused:

So before the individual keys were pressed one after another, but now they're pressed in one go. If the machine is on high load and the key presses happen too quickly, not all of the key presses would be recognized. Note that the actual key presses are handled in HMP, so the guest could miss keyboard interrupts.

Cc: @xeji
