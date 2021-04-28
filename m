From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Wed, 28 Apr 2021 07:18:38 +0000
Message-ID: <58121.c828211243@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-828211243
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i totally agree that this should have rock-solid tests.
It's one thing if i lock myself out of my system, but it's a completly other thing if that happens to someone else.

the hardest thing about the tests was to implement support for booting via EFI on the very first boot (which is what #73768 adressed).
It is a non trivial change.

there are several scenarios to be covered by tests:
- initial boot in BIOS-mode -> install EFI -> reboot into EFI-mode
- initial boot in EFI-mode -> install EFI -> reboot into EFI-mode
